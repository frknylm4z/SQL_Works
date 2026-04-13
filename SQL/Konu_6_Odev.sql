/*
facebook_ads_basic_daily
facebook_adset
facebook_campaign
google_ads_basic_daily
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
)
,

kampanya_gunluk AS (
    SELECT
        ad_date,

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
            ELSE SUM(spend) / SUM(impressions) * 1000
        END AS cpm,

        -- ROMI
        CASE
            WHEN SUM(spend) = 0 THEN 0
            ELSE (SUM(value) - SUM(spend)) / SUM(spend)
        END AS romi

    FROM birlesim
    GROUP BY ad_date, utm_campaign
)

SELECT * FROM kampanya_gunluk;