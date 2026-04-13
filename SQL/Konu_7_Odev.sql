/* Görevler--
1. Aşağıdaki verileri içeren bir örnek oluşturmak için önceki ödevdeki CTE'yi yeni (ikinci) bir CTE'de kullanın:

ad_month — reklamın görüntülendiği ayın ilk günü (ad_date'ten elde edilir);
utm_campaign, total cost*, number of impressions, number of clicks, conversion value,
 CTR, CPC, CPM, ROMI — önceki ödevde olduğu gibi aynı koşullara sahip aynı alanlar.

2. Aşağıdaki alanlarla bir sonuç seçimi yapın:

ad_month;
utm_campaign, total cost, number of impressions, number of clicks, conversion value, CTR, CPC, CPM, ROMI;
3. Her aydaki her utm_campaign için yeni bir alan ekleyin: 'Mevcut aydaki CPM, CTR ve ROMI'nin bir önceki aya göre yüzde olarak farkı.

 */


WITH birlesim AS (


    -- Facebook
    SELECT
        fabd.ad_date,
        fabd.url_parameters,
        fa.adset_name,
        fc.campaign_name,
        COALESCE(fabd.spend, 0)        AS spend,
        COALESCE(fabd.impressions, 0)  AS impressions,
        COALESCE(fabd.reach, 0)        AS reach,
        COALESCE(fabd.clicks, 0)       AS clicks,
        COALESCE(fabd.leads, 0)        AS leads,
        COALESCE(fabd.value, 0)        AS value
    FROM facebook_ads_basic_daily fabd
    LEFT JOIN facebook_adset fa ON fabd.adset_id = fa.adset_id
    LEFT JOIN facebook_campaign fc ON fabd.campaign_id = fc.campaign_id


    UNION ALL

    -- Google
    SELECT
        ad_date,
        url_parameters,
        adset_name,
        campaign_name,
        COALESCE(spend, 0)        AS spend,
        COALESCE(impressions, 0)  AS impressions,
        COALESCE(reach, 0)        AS reach,
        COALESCE(clicks, 0)       AS clicks,
        COALESCE(leads, 0)        AS leads,
        COALESCE(value, 0)        AS value
    FROM google_ads_basic_daily
),

kampanya_aylik AS (
    SELECT
        date_trunc('month', ad_date)::date AS ad_month,

        CASE
            WHEN lower(substring(url_parameters FROM 'utm_campaign=([^&]+)')) = 'nan'
            THEN NULL
            ELSE lower(substring(url_parameters FROM 'utm_campaign=([^&]+)'))
        END AS utm_campaign,

        SUM(spend)        AS total_spend,
        SUM(impressions)  AS total_impressions,
        SUM(clicks)       AS total_clicks,
        SUM(value)        AS total_value,

        -- CTR
        CASE
            WHEN SUM(impressions) = 0 THEN 0
            ELSE SUM(clicks)::float / SUM(impressions)
        END AS ctr,

        -- CPC
        CASE
            WHEN SUM(clicks) = 0 THEN 0
            ELSE SUM(spend) / SUM(clicks)
        END AS cpc,

        -- CPM
        CASE
            WHEN SUM(impressions) = 0 THEN 0
            ELSE ROUND((SUM(spend)::numeric / SUM(impressions)::numeric) * 1000,0)
        END AS cpm,

        -- ROMI
        CASE
            WHEN SUM(spend) = 0 THEN 0
            ELSE (SUM(value)::float - SUM(spend)) / SUM(spend)
        END AS romi
    FROM birlesim
    GROUP BY
        ad_month,
        utm_campaign
),

kampanya_aylik_lag AS (
    SELECT
        ad_month,
        utm_campaign,

        total_spend,
        total_impressions,
        total_clicks,
        total_value,

        ctr,
        cpc,
        cpm,
        romi,

        -- Önceki ay değerleri
        LAG(cpm)  OVER (PARTITION BY utm_campaign ORDER BY ad_month) AS prev_cpm,
        LAG(ctr)  OVER (PARTITION BY utm_campaign ORDER BY ad_month) AS prev_ctr,
        LAG(romi) OVER (PARTITION BY utm_campaign ORDER BY ad_month) AS prev_romi

    FROM kampanya_aylik
)
SELECT
    ad_month,
    utm_campaign,

    total_spend       AS total_cost,
    total_impressions AS number_of_impressions,
    total_clicks      AS number_of_clicks,
    total_value       AS conversion_value,

    ctr,
    cpc,
    cpm,
    romi,

    -- CPM yüzde fark
    CASE
        WHEN prev_cpm IS NULL OR prev_cpm = 0 THEN NULL
        ELSE ROUND(((cpm - prev_cpm) / prev_cpm)::numeric,2)
    END AS cpm_change_pct,

    -- CTR yüzde fark
    CASE
        WHEN prev_ctr IS NULL OR prev_ctr = 0 THEN NULL
        ELSE ROUND(((ctr - prev_ctr) / prev_ctr)::numeric,2)
    END AS ctr_change_pct,

    -- ROMI yüzde fark
    CASE
        WHEN prev_romi IS NULL OR prev_romi = 0 THEN NULL
        ELSE ROUND(((romi - prev_romi) / prev_romi)::numeric, 2)
    END AS romi_change_pct

FROM kampanya_aylik_lag;