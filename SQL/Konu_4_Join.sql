select *
from musteriler_aes_work;

select *
from siparisler_aes_work;
--INNER JOİN
select A.*,B.siparis_id ,B.urun 
from musteriler_aes_work A
inner join siparisler_aes_work B
on A.musteri_id = B.musteri_id ;
--RİGHT JOİN
select A.*,B.siparis_id ,b.urun 
from musteriler_aes_work A
left join siparisler_aes_work B
on A.musteri_id = B.musteri_id ;
--Ornek
select OD.*, P.price, OD.quantity* P.price as Gelir 
from orderdetails_w3schools_aes OD
left join products_w3schools_aes P 
on OD. productid = P. productid;
--Ornek2
with cte_1 as 
(
select OD.*, P.price, OD.quantity* P.price as Gelir 
from orderdetails_w3schools_aes OD
left join products_w3schools_aes P 
on OD. productid = P. productid
)
select orderid, sum(quantity) as total_quantity, sum(gelir) as toplam_gelir, count(productid ) as urunler
from cte_1
group by orderid 
order by orderid;
--ornek3
with cte_employee as 
(
select O.*, concat(E.firstname,' ', E.lastname) full_name
from orders_w3schools_aes O
left join employees_w3schools_aes E
on O.employeeid = E.employeeid
)

select full_name, count(orderid) as Siparis_alma_sayisi
from cte_employee
group by 1
order by count(orderid) desc;
