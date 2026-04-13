--Date and datetime--

select current_date
select current_time
select now()
select current_timestamp
--convert string to date

select extract(year from '2024-03-11') as date --extract tarihten bir bölümü çıkarır
select to_date ('2024-03-11','YYYY-MM-DD')
--Tarih için böyle diğer veri tipler için cast yani select '15'::int ile çevirme yapılır
select extract(year from to_date ('2024-03-11','YYYY-MM-DD'))

select to_date(a,'DD-MM-YYYY'),
		to_date(b,'MM/DD/YYYY'),
		to_date(c,'YYYY Mounth DD'),
		to_date(d,'DD-MM-YYYY HH:MI:SS AM'),
		to_date(e,'MM/DD/YYYY HH24:MI'),
		to_date(f,'YYYY-Mon-DD HH24:MI')
from public.aes_string_to_datetime

select a::date, b::date, c::date, d::timestamp, e::timestamp, f::timestamp
from public.aes_string_to_datetime
--b ve c sutunu yanlış formatla çevirlmiş ama bu da kullanılabilir.
--_________________________________________________________--

select*
from public.orders_aes
where order_time::date = '2024-01-25' --timestamp formatındaysa ::date yaz yada tam saatine kadar yaz

select *
from public.orders_Aes
where order_time = current_date-600
.-- INTERVAL
select NOW();
SELECT NOW()+ INTERVAL '1 day'; 	--Şu anki zamana 1 gün ekler
SELECT NOW()- INTERVAL '2 weeks';	--2 hafta çıkarır
SELECT NOW()+ INTERVAL '3 months';	--3 ay ekler
SELECT NOW()- INTERVAL '2 years'; 	--2 yıl çıkarır
SELECT NOW()+ INTERVAL '4 hours'; 	-- 4 saat ekler
SELECT NOW()+ INTERVAL '30 minutes'; --30 dakika ekler
SELECT NOW()+ INTERVAL '10 seconds';  --10 saniye ekler

--örnek 1!
select *
from public.orders_aes
where order_time >= (select max(order_time) - interval '2 weeks' from public.orders_aes)

--Örnek 2!
SELECT
   *, order_time AS son_2hafta 
FROM public.orders_aes
WHERE order_time >= (
    SELECT MAX(order_time) - INTERVAL '2 weeks'
    FROM public.orders_aes
);

--Örnek3!
SELECT
    *,
    CASE
        WHEN order_time >= (
            SELECT MAX(order_time) - INTERVAL '2 weeks'
            FROM public.orders_aes
        )
        THEN order_time
        ELSE NULL
    END AS son_2hafta
FROM public.orders_aes;




