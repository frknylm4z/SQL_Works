
select * --distinct shipperid -> burası böyle olursa unique olanları getirir.
from orders_w3schools_aes
--where customerid <30 or customerid >70 ;		--or
/*where customerid is null [bu sutunda boş hücreli satırları getir]
	where customerid is not null not in ....
*/
where orderid in (10252,10266,10293,10295,10340); --direk konum getirir. Stringler içi '' kullanılır


select * 
from customer_aes 
where customer_city like 'I%' ; --like (büyük verilerde sorguyu yavaşlatır)

--Cast (Veri tipi değiştirme)
SELECT CAST('100' AS INTEGER);-- char veri int oldu.
SELECT '100' * 5; --bu kod hata verir. String ile int çarpılamaz aynı veri değil.
SELECT '100' ::varchar *5; -- :: CAST() demek oluyor ama 
SELECT SUM(CAST(Price AS INTEGER)); --Tabloda price sayı gibi gözükebilir ama string girilmiş gibi düşünün.
SELECT SUM(Price :: INTEGER);-- üstteki cast formülünün alternatif yazılışı

--Veri toplama

select count(*),count(distinct order_id ) --198 sipariş 100 farklı kişiden sipariş. Count(*) tüm satır sayısı count(distinct order_id ) eşssiz sipariş sayısı.
from order_detail_aes;
--count(distinct order_id ) ve order by order_id desc dersek en çok sipariş verilen eşsiz kullanıcının ürününü yani en popüler ürünü buluruz

select product_id, sum(quantity)
from order_detail_aes
group by product_id 
order by sum(quantity) desc;

--having kullanımı

select product_id, sum(quantity)
from order_detail_aes
group by product_id 
having sum(quantity) > 100 --where bölümünde Sum()gibi mantık formülleri kullandırılmaz havingde kullanman gerekir.
order by sum(quantity) desc;



