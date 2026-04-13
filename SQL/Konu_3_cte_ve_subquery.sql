--subquery
--in
select *
from orderdetails_w3schools_aes
where productid in (
					select productid 
					from products_w3schools_aes
					where price >50
					)
;
select *
from products_w3schools_aes
where price > (
    select avg(price)
    from products_w3schools_aes
);
/*
Normalde where ile sum,avg.. metrikleri kullanamazsın. Ama sorgu içinde sorgu ile mümkün.

Filtreleme → WHERE ve HAVING
Metrik hesaplama → SELECT, HAVING, subquery
Sıralama → ORDERby

anladığım kadarıyla having koşul belirliyor aynı where gibi.
yani groupby yapıldaktan sonraki where gibi çalışır. 
Farklı olarak ><= yanı sıra sum,avg gibi metrikler kullanılabiliyor.
sum,avg kullanmak istiyorsak select te belirtmemiz gerekli. Nadiren group by kullanmadan having de kullanılabilir

*/

--from subquery
select *
from(
select orderid, sum(quantity) as total_quantity
from orderdetails_w3schools_aes
group by orderid
) D
where D.total_quantity > 100

/* without from subquery
select orderid, sum(quantity) as total_quantity
from orderdetails_w3schools_aes
group by orderid
having sum(quantity)>100 

--having total_quantity>100 olarak yazamazsın. sql çalışma sırası yazım sırasından farklı. Total_quantity kolonunu bulamaz.
*/

--select subquery

select productid ,price ,
(select avg(price)from products_w3schools_aes),
price - (select avg(price)from products_w3schools_aes) as Standartsapma
from products_w3schools_aes


--CTE
with cte_1 as --geçici tablodur.Sadece bu sorguda çalışır.Fiziksel yer kaplamaz.
(
select orderid, sum(quantity) as total_quantity
from orderdetails_w3schools_aes
group by orderid
)
select * from cte_1 ;

--UNION ALL
select *
from table_aes_a
union all
select *
from table_aes_b

-- UNION
select *
from table_aes_a
union
select *
from table_aes_b
order by id



