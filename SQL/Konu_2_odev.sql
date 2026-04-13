SELECT
 ad_date,campaign_id,
 SUM(spend)        AS sum_spend,
 SUM(impressions)  AS sum_impressions,
 SUM(clicks)       AS sum_clicks,
 SUM(value)        AS sum_value,
 (SUM(spend)::numeric / SUM(clicks)::numeric)        AS cpc,  
 (SUM(spend)::numeric / SUM(impressions)::numeric)*1000   AS cpm, 
 (SUM(clicks)::numeric / SUM(impressions)::numeric) * 100 AS ctr,
 ((SUM(value)::numeric - SUM(spend)::numeric) / SUM(spend)::numeric) * 100 AS romi
FROM facebook_ads_basic_daily
WHERE clicks > 0                   
GROUP BY ad_date, campaign_id
ORDER BY ad_date, campaign_id ;

/* HATALI ÖDEV
SELECT
    ad_date,campaign_id,			--SELECT DISTINCT campaign_id, ad_date doğru kullanım değildir. Toplama yapmaz,metrik hesaplamaz.
    SUM(spend)        AS toplam_maliyet,
    SUM(impressions)  AS gosterim_sayisi,
    SUM(clicks)       AS tiklama_sayisi,
    SUM(total)  AS total_value,

    SUM(spend) / SUM(clicks)                     AS cpc,
    (SUM(spend) / SUM(impressions)) * 1000       AS cpm,
    SUM(clicks) * 1.0 / SUM(impressions)         AS ctr,
    (SUM(total) - SUM(spend)) / SUM(spend) AS romi

FROM facebook_ads_basic_daily
WHERE
    clicks > 0
    AND impressions > 0
    AND spend > 0
GROUP BY ad_date, campaign_id
ORDER BY ad_date, campaign_id;
*/
