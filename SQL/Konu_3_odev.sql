
--cte
WITH cte_facebook AS (
    SELECT
        ad_date,
        'Facebook Ads' AS media_source,

        SUM(spend)        AS sum_spend,
		SUM(impressions)  AS sum_impressions,
 		SUM(clicks)       AS sum_clicks,
 		SUM(value)        AS total_conversion_value
    FROM facebook_ads_basic_daily
    GROUP by  ad_date, media_source
),
cte_google AS (
    SELECT
        ad_date,
        'Google Ads' AS media_source,
											--üstteki 2 kolon grupladıklarımız alttakilerde grup sonucu oluşacaklar sutunlar.
        SUM(spend)        AS sum_spend,
		SUM(impressions)  AS sum_impressions,
 		SUM(clicks)       AS sum_clicks,
 		SUM(value)        AS total_conversion_value
    FROM google_ads_basic_daily
    GROUP by  ad_date, media_source	--işte bu yüzden selectteki her sutun groupta olmalı. Selectte ham sutun ve sum,avg gibi aggregate fonksiyon harici birşey olamaz.
)

-- UNION
SELECT *
FROM cte_facebook
UNION ALL
SELECT *
FROM cte_google
ORDER BY ad_date;
