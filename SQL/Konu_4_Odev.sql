/*
facebook_ads_basic_daily;
facebook_adset;
facebook_campaign;
google_ads_basic_daily;
*/
/*
ad_date - Facebooktaki reklamın tarihi
campaign_name - Facebook kampanyasının adı
adset_name - Facebook reklam setinin adı
spend, impressions, reach, clicks, leads, value - ilgili günlerdeki kampanyaların ve reklam setlerinin metrikleri*/

--cte ve joinler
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
)
,
--Union all ile facebook&google satır birleşimi ve aggregatelerle birlikte son select.
 final_tablo as 
(
select * from facebook_data

union all

select * from google_data
),

aggregated_data AS (
    SELECT
        ad_date,
        media_source,
        campaign_name,
        adset_name,
        SUM(spend)       AS sum_spend,
        SUM(impressions) AS sum_impressions,
        SUM(clicks)      AS sum_clicks,
        SUM(value)       AS total_conversion_value
    FROM final_tablo
    GROUP BY
        ad_date,
        media_source,
        campaign_name,
        adset_name
    order by 1
)
select * from aggregated_data;