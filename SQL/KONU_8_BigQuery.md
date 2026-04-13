# Session_8 (14 Jan 25)


# BigQuery Konsolunun Ana Öğeleri:

1. ADD --> yeni veri kaynakları eklemek için.
2. Veri şeması (Explorer panel).

Hiyerarşi: Project --> Saved Queries --> Datasets --> Tables


3. Yönetim araçlarını içeren bir açılır panel.

Sol üstte mercek işareti: Analysis--> 
    BigQuery Studio --> Sorgular yazdığımız konsol
    Data Transfers, 
    Scheduled Queries --> Belirli bir zamanlamaya göre güncellenen sorguları içeren bölüm


4. Sorgu girmek için kullanabileceğiniz alan. --> Dbeaver benzeri sorguları yazdığımız alan

5. Sorgu işleminin sonucu. --> --> Dbeaver benzeri sorgu sonuçlarını gösteren alan


6. Sorgu durumu (tamamlandı veya tamamlanmadı, hatalar ve sorgu boyutu).



# TO ADD PUBLIC DATASET

ADD --> In the search bar --> Public --> Public Datasets --> Search Marketplace --> Google  

Go back --> Ödev page --> Click the events_20210131 


SELECT
  *
FROM
  bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131
LIMIT
  100;



# backtick kullanımı ` (Alt + ,)

SELECT
  *
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
LIMIT
  100;


# Shortcuts:

- Ctrl + Shift + f --> Format query
- Ctrl + Enter or Ctrl + e --> Run query or highlighted query
- F1 --> List of editor shortcuts 
- Ctrl + Alt + t --> New Tab
- 


# Save queries:

SAVE --> Save query (Classic)

# Save results:

Save Results --> CSV (Google Drive) or CSV(local file) or Google Sheets

# LIMIT kullanımı maliyeti etkilemez. 
Ama performansı etkiler.

# 1 TB --> 6$

# Geçici Tablolar (Temporary Tables) ve Görünümler:
- BigQuery'deki geçici tablolar, bir oturum veya sorgu sırasında oluşturulan sonuçları geçici olarak saklamanıza olanak tanır.
- Oturuma özgüdürler; bu nedenle veri kümenizde depolamak veya yönetmek konusunda endişelenmenize gerek yoktur.
- Geçici tablolar oluşturmanın iki yolu vardır: 
- İşleme sonuçlarının önbelleğe alınması: 
- Bu sayede veri ambarına bir dahaki sefere aynı sorguyu yazdığınızda BigQuery sorguyu tekrar işlemez; sadece sonucu geçici tablodan alır. Bu, performansı artırır (sorguyu tekrar çalıştırmanız gerekmediği için yalnızca sonucu bellekten almanız yeterlidir) ve tekrarlanan sorguların maliyetini azaltır (Google, önbelleğe alınmış verileri döndüren sorgular için ücret almaz).
- CREATE TEMP TABLE kullanarak bir sorgu içinde geçici tablo oluşturma
- Geçici tablo ile çalışmayı bitirdiğinizde DROP deyimini kullanarak tabloyu manuel olarak silebilirsiniz; ya da 24 saat sonra otomatik olarak silinir.


--Öncelikle Ödev sayfasındaki;


-- Temporary Table: Extract top 100 events with specific fields for analysis
BEGIN
  -- Create a temporary table
  CREATE TEMP TABLE temp_events AS
  SELECT 
      event_date, 
      event_name, 
      event_value_in_usd, 
      user_id, 
      platform
  FROM 
      `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131`
  WHERE 
      event_name = 'purchase'
  ORDER BY 
      event_value_in_usd DESC
  LIMIT 100;

  -- Query the temporary table
  SELECT *
  FROM temp_events;
END;


# Before create View Create a dataset "my_dataset"
- hypnotic-seat-447719-q3 --> üç nokta --> Create dataset --> my_dataset

-- View: Create a view to analyze user behavior for purchases
CREATE OR REPLACE VIEW `hypnotic-seat-447719-q3.my_dataset.purchase_events_view` AS
SELECT 
    event_date, 
    event_name, 
    event_value_in_usd, 
    user_id, 
    platform
FROM 
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131`
WHERE 
    event_name = 'purchase'
ORDER BY 
    event_value_in_usd DESC;



# Scheduled Queries

SELECT
  *
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
LIMIT
  100;

Schedule Menu at the top --> Name for scheduled query --> g4_event_query_scheduled 

# Neden zamanlanmış sorgulara ihtiyacınız var?

Analistler, genellikle belirli bir düzenle gerçekleştirilmesi gereken görevlerle karşılaşırlar. 
Örneğin özet raporlar oluşturmak veya temel metrikleri hesaplamak gibi.
Zamanlanmış sorguların yardımıyla bu tür görevleri otomatikleştirebilir ve her seferinde manuel olarak veri toplamak zorunda kalmadan işlemlerinizi belirli bir sıklıkta gerçekleştirebilirsiniz.



# Böümlenmiş Tablolar (Partitioned Tables):

Bölümlenmiş tablolar, BigQuery'de verileri düzenlemenin bir yoludur; 
daha verimli sorgu yönetimi ve yürütme için büyük bir tabloyu ayrı bölümlere ayırmanıza olanak tanır.


- Bölümlenmiş tablolar mı yoksa filtreleme mi?
Aklınıza çok mantıklı bir soru gelebilir: 
"Normal bir tablo oluşturup verileri tarihe göre filtreleyebiliyorsak normal bir tabloyla bölümlenmiş tablo arasındaki fark nedir?"
Bu nedenle depolama tasarımı perspektifinden bakıldığında- bu tür bölümlendirmeye izin veren veriler için bölümlendirilmiş tabloların kullanılması iyi bir uygulama olarak kabul edilir.

--Partitioned Tables:

SELECT
  *
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
LIMIT
  100;


SELECT
  *
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210101`
LIMIT
  100;



SELECT
  event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210101`
LIMIT
  100;



SELECT
  distinct event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210101`
LIMIT
  100;

-----------------------



-- Başka bir yöntem daha var:

SELECT
  distinct event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210101`
LIMIT
  100;


SELECT
  distinct event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` --backtick
WHERE _table_suffix = '20210101'--single quotes
LIMIT
  100;



SELECT
  distinct event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` 
WHERE _table_suffix >= '20210101'
LIMIT
  100;


--IN
SELECT
  distinct event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` 
WHERE _table_suffix IN ('20210101', '20210131')
LIMIT
  100;

--BETWEEN AND
SELECT
  distinct event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` 
WHERE _table_suffix BETWEEN '20210101' AND '20210131'
LIMIT
  100;



# DBEAVER ile BIG QUERY FARKLARI:

- Dbeaver ile aynı kullanım

# Regular Expressions:
-- Substring Usage Example
select regexp_substr(url_parameters, 'utm_source=([^$#&]+)') as utm_source, 
 	     regexp_substr(url_parameters, 'utm_medium=([^$#&]+)') as utm_medium, 
 	     regexp_substr(url_parameters, 'utm_campaign=([^$#&]+)') as utm_campaign
from google_ads.google_ads_basic_daily
limit 1;

-- Replace Usage Example
select regexp_substr(url_parameters, 'utm_source=([^$#&]+)') as utm_source, 
       regexp_replace(url_parameters, 'utm_source=([^$#&]+)', 'utm_source=google_ads') as utm_source_replaced
from google_ads.google_ads_basic_daily
limit 1;

-- Extract & Extract All Usage Example
select regexp_extract(url_parameters, 'utm_([^$#&=]+)') as utm_name, 
       regexp_extract_all(url_parameters, 'utm_([^$#&=]+)') as utm_names
from google_ads.google_ads_basic_daily
limit 1;


- Ufak farklar var.
  # Types Casting: 

  -- Cast, Safecast and Parsing
SELECT
  CAST(spend AS string) AS string_spend,
  PARSE_BIGNUMERIC(CAST(spend AS string)) AS bignum_spend,
  PARSE_NUMERIC(CAST(spend AS string)) AS num_spend,
  SAFE_CAST(spend AS string) AS string_spend
FROM
  `google_ads.google_ads_basic_daily`
LIMIT
  1; 
  
-- Convert UNIX timestamp TO time
SELECT
  TIMESTAMP_MICROS(event_timestamp)
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131`
LIMIT
  10;


# Date Diff:

-- Calculate difference betweeen two dates

SELECT 
  CURRENT_DATE() AS ct,
  TIMESTAMP_MICROS(event_timestamp) AS et,
  CURRENT_DATE() - DATE(TIMESTAMP_MICROS(event_timestamp)),
  DATE_DIFF(CURRENT_DATE(), DATE(TIMESTAMP_MICROS(event_timestamp)), day),
  DATE_DIFF(CURRENT_DATE(), DATE(TIMESTAMP_MICROS(event_timestamp)), month),
  DATE_DIFF(CURRENT_DATE(), DATE(TIMESTAMP_MICROS(event_timestamp)), year)
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131`
LIMIT
  10;



# Nested Tables (İç içe geçmiş yapılar):

# Bir diziden belirli bir öğe nasıl alınır?
Dizi, öğelerden oluşan bir koleksiyondur, değil mi? Bazen bir diziden sadece belirli bir öğeyi almamızı gerektiren durumlar olabilir. 
Örneğin bir dizinin ilk değerini almak isteyebiliriz.
Bir sütundaki bir dizinin öğelerine erişmek için hangi öğeyi almak istediğinizi belirtmenize olanak tanıyan özel bir indeksleme işlevi vardır. 
Bu işlevin adı, OFFSET()’tir.

Record --> Struct
Repeated --> Array

Record --> Struct
Nullable --> Single record (not array)


# Pratikler:

SELECT
  DISTINCT event_name
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131`
LIMIT
  100;




SELECT 
  DATE(TIMESTAMP_MICROS(event_timestamp)) AS event_date,
  event_name,
  event_params
  --(SELECT value.int_value FROM e.event_params WHERE key = 'ga_session_id') AS ga_session_id,
  --REGEXP_EXTRACT((SELECT value.string_value FROM e.event_params WHERE key = 'page_location'), r'(?:\w+\:\/\/)?[^\/]+\/([^\?#]*)') AS page_path,
  --(SELECT value.string_value FROM e.event_params WHERE key = 'session_engaged') AS is_session_engaged
FROM bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131 AS e 
LIMIT 1000;


# UNNEST()

-- Her bir event için tüm event_param'ları düzleştir
SELECT
  event_name,
  param.key,
  param.value
FROM
  bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131,
  UNNEST(event_params) AS param
LIMIT 100;


--UNNEST Fonksiyonu ve Filtreleme
SELECT
  event_name,
  ep.key AS param_key,
  ep.value.string_value AS param_value
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131`,
  UNNEST(event_params) AS ep
WHERE
  ep.key = 'currency';



# ARRAY_LENGTH()

-- Her bir event için event_params içindeki parametre sayısını hesapla
SELECT
  event_name,
  ARRAY_LENGTH(event_params) AS param_count
FROM
  `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131`
LIMIT 100;


# OFFSET:

--GA4 E-ticaret Verisinde 'view_item' Olayının Parametrelerini Çekme
SELECT
  event_name,
  event_param.key AS param_key,
  event_param.value.string_value AS param_value,
  param_offset AS param_index -- OFFSET için alias kullanımı
FROM
  bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_20210131,
  UNNEST(event_params) AS event_param WITH OFFSET AS param_offset -- Alias tanımlandı
WHERE
  event_name = 'view_item'
  AND param_offset = 0 -- OFFSET alias kullanımı
LIMIT 100;







# ÖDEV_8-9:

# Görev-1:

select
  timestamp_micros(event_timestamp) as event_timestamp,
  event_name,
  user_pseudo_id,
  (select value.int_value from e.event_params where key = 'ga_session_id') as session_id,
  geo.country,
  device.category as device_category,
  traffic_source.source,
  traffic_source.medium,
  traffic_source.name as campaign
from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` e
where
  _TABLE_SUFFIX >= '20210101'
  and event_name in ('session_start', 'view_item', 'add_to_cart', 'begin_checkout', 'add_shipping_info', 'add_payment_info',  'purchase')



# Görev-2:

with cr_events as (
  select
    timestamp_micros(event_timestamp) as event_timestamp,
    event_name,
    user_pseudo_id ||
      cast((select value.int_value from e.event_params where key = 'ga_session_id') as string)
      as user_session_id,
    traffic_source.source,
    traffic_source.medium,
    traffic_source.name as campaign
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` e
  where
    event_name in ('session_start', 'add_to_cart', 'begin_checkout', 'purchase')
),


events_count as (
  select
    date(event_timestamp) as event_date,
    source,
    medium,
    campaign,
    count(distinct user_session_id) as user_sessions_count,
    count(distinct case when event_name = 'add_to_cart' then user_session_id end) as added_to_cart_count,
    count(distinct case when event_name = 'begin_checkout' then user_session_id end) as began_checkout_count,
    count(distinct case when event_name = 'purchase' then user_session_id end) as purchased_count
  from cr_events
  group by 1,2,3,4
)


select
  event_date,
  source,
  medium,
  campaign,
  user_sessions_count,
  added_to_cart_count / user_sessions_count as visit_to_cart,
  began_checkout_count / user_sessions_count as visit_to_checkout,
  purchased_count / user_sessions_count as visit_to_purchase,
from events_count


order by 1 desc


# Görev-3:

with user_sessions as (
  select
    user_pseudo_id ||
      cast((select value.int_value from unnest(event_params) where key = 'ga_session_id') as string)
      as user_session_id,
    regexp_extract(
      (select value.string_value from unnest(event_params) where key = 'page_location'),
      r'(?:\w+\:\/\/)?[^\/]+\/([^\?#]*)') as page_path,
    (select value.string_value from unnest(event_params) where key = 'page_location') as page_location
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` e
  where
    _table_suffix between '20200101' and '20201231'
    and event_name = 'session_start'
),


purchases as (
  select
    user_pseudo_id ||
      cast((select value.int_value from e.event_params where key = 'ga_session_id') as string)
      as user_session_id
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` e
  where
    _table_suffix between '20200101' and '20201231'
    and event_name = 'purchase'
)


select
  s.page_path,
  count(distinct(s.user_session_id)) as sessions_count,
  count(distinct(p.user_session_id)) as purchases_count,
  count(distinct(p.user_session_id))/count(distinct(s.user_session_id)) as cr_to_purhcase
from user_sessions s
left join purchases p using(user_session_id)
group by 1
order by 2 desc



# Görev-4:

with user_sessions as (
  select
    user_pseudo_id ||
      cast((select value.int_value from unnest(event_params) where key = 'ga_session_id') as string)
      as user_session_id,
    sum(
      coalesce(
        (select value.int_value from unnest(event_params) where key = 'engagement_time_msec'), 0))
    as total_engagement_time,
    case
      when
        sum(
          coalesce(
            safe_cast(
              (select value.string_value from unnest(event_params) where key = 'session_engaged') as integer), 0)
        ) > 0
      then 1
      else 0
    end as is_session_engaged
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` e
  group by 1
),


purchases as (
  select
    user_pseudo_id ||
      cast((select value.int_value from e.event_params where key = 'ga_session_id') as string)
      as user_session_id
  from `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*` e
  where
    event_name = 'purchase'
)


select
  corr(s.total_engagement_time, case when p.user_session_id is not null then 1 else 0 end) as engagement_time_to_purchase_corr,
  corr(s.is_session_engaged, case when p.user_session_id is not null then 1 else 0 end) as engaged_session_to_purchase_corr,
from user_sessions s
left join purchases p using(user_session_id)