------------JSON-------------
select info -> 'customer' AS customer
from public.orders_aes_json
--Varchar format
SELECT info ->> 'customer' AS customer
FROM public.orders_aes_json;
--COUNT JSON: Not working !
SELECT info -> 'customer' AS customer, count(*)
FROM public.orders_aes_json
group by 1;
--COUNT varchar
SELECT info ->> 'customer' AS customer, count(*)
FROM public.orders_aes_json
group by 1;
--where
select info ->> 'customer' as musteri
FROM public.orders_aes_json
where info -> 'items' ->> 'product' = 'Diaper'

-- önemli not '->' key İÇİNDEN seçer '->>' veriyi text/string yapar..
--onemli ornek !!
select info ->> 'customer' as musteri,
		info -> 'items'->> 'products' as products,
		info -> 'items'->> 'qty' as qty
FROM public.orders_aes_json
where cast(info -> 'items' ->> 'qty' as integer) <= 2 --BURADA

--Agregates min,max....
select
MIN (cast (info -> 'items' ->> 'qty' as integer)),
Max (cast (info -> 'items' ->> 'qty' as integer)),
SUM (cast (info -> 'items' ->> 'qty' as integer)),
AVG (cast (info -> 'items' ->> 'qty' as integer))
FROM public.orders_aes_json

--Son nesnesini bir anahtar-değer çiftleri

select info,json_each (info)
from public.orders_aes_json;


