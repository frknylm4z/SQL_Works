/*Ek görev tanımı:

Dört tablodaki verileri birleştirerek, toplam harcaması 500.000'den fazla olan tüm kampanyalar arasında en yüksek ROMI'ye sahip kampanyayı belirleyin.
Bu kampanya içinde, en yüksek ROMI'ye sahip reklam grubunu (adset_name) belirleyin.


Görevin sonucu:

En yüksek ROMI'ye sahip kampanyanın adı bulunur.
SQL sorgusu çalıştırılır ve sonuç döndürülür.
 * 
 * ROMI = (Conversion Value - Spend) / Spend !!!!!!!!!!!!!
 * 
*/
WITH facebook_data AS (
    SELECT
        f.ad_date,
        c.campaign_name,
        a.adset_name,
        'facebook' AS media_source,
        f.spend,
        f.impressions,
        f.reach,
        f.clicks,
        f.leads,
        f.value

    FROM facebook_ads_basic_daily f
    LEFT JOIN facebook_adset a
        ON f.adset_id = a.adset_id
    LEFT JOIN facebook_campaign c
        ON f.campaign_id = c.campaign_id
),
google_data as
(
SELECT
    ad_date,
    campaign_name,
    adset_name,
    'google' AS media_source,
    spend,
    impressions,
    reach,
    clicks,
    leads,
    value

FROM google_ads_basic_daily
),

--Union all ile facebook&google satır birleşimi
 final_tablo as 
(
select * from facebook_data

union all

select * from google_data
),

campaign_agg AS (
    SELECT
        campaign_name,
        SUM(spend) AS total_spend,
        SUM(value) AS total_value,
        (SUM(value) - SUM(spend))::numeric / SUM(spend) AS romi
    FROM final_tablo
    GROUP BY campaign_name
    HAVING SUM(spend) > 500000
),

best_campaign AS (
    SELECT campaign_name
    FROM campaign_agg
    ORDER BY romi DESC
    LIMIT 1
),

adset_agg AS (
    SELECT
        f.campaign_name,
        f.adset_name,
        SUM(f.spend) AS adset_spend,
        SUM(f.value) AS adset_value,
        (SUM(f.value) - SUM(f.spend))::numeric / SUM(f.spend) AS adset_romi
    FROM final_tablo f
    JOIN best_campaign bc
        ON f.campaign_name = bc.campaign_name
    GROUP BY f.campaign_name, f.adset_name
)

SELECT
    campaign_name,
    adset_name,
    adset_romi
FROM adset_agg
ORDER BY adset_romi DESC
LIMIT 1;