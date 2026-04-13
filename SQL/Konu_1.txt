SELECT orderid, customerid, orderdate
FROM public.orders_w3schools_aes
WHERE customerid BETWEEN 41 AND 65 --where customerid > 40 and customerid < 66 Aynı kod(!Between parametreleri dahildi >= ve <= anlamları var)
and orderdate > '1996-08-02'
order by customerid ; --order by customerid yada customerid asc artan sıralama. customerid desc azalan sıralama

select price,price*1.05 as price_enflasyon /*yeni kolon oluşturmak tabloda değişiklik yaratmaz.Sadece sorguda gözükür.
											 Burada kolon adı değiştirdik ve çoklu yorum satırıda böyle oluyor*/
from products_w3schools_aes pwsa; --as pwsa da yazılabilir tablo adını kısalttık.

select customerid, count(*) as cnt --count(*) ile seçtiğimiz tüm kolonların veri sayısını ver komutu verdik ancak zaten sadece customerid seçtik bura için
from orders_w3schools_aes
where orderdate > '1996-08-02' and orderdate < '1996-11-20'
group by customerid
order by customerid; -- sıralama where,group,order şeklinde olur.