WITH facebook_ads AS (
    SELECT
        fc.campaign_name,
        fa.adset_name,
        SUM(fabd.spend) AS spend,
        SUM(fabd.value) AS value
    FROM facebook_ads_basic_daily fabd
    LEFT JOIN facebook_adset fa ON fabd.adset_id = fa.adset_id
    LEFT JOIN facebook_campaign fc ON fabd.campaign_id = fc.campaign_id
    GROUP BY fc.campaign_name, fa.adset_name
),
google_ads AS (
    SELECT
        campaign_name,
        adset_name,
        SUM(spend) AS spend,
        SUM(value) AS value
    FROM google_ads_basic_daily
    GROUP BY campaign_name, adset_name
),
all_ads AS (
    SELECT 'Facebook Ads' AS media_source, * FROM facebook_ads
    UNION ALL
    SELECT 'Google Ads' AS media_source, * FROM google_ads
)
SELECT
    media_source,
    campaign_name,
    adset_name,
    SUM(spend) AS toplam_maliyet,
    ((SUM(value)::numeric - SUM(spend)::numeric) / SUM(spend)::numeric) * 100 AS ROMI
FROM all_ads
WHERE value IS NOT NULL AND spend <> 0
GROUP BY media_source, campaign_name, adset_name
HAVING SUM(spend) > 500000
ORDER BY ROMI DESC;