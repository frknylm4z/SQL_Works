--Window functions
--SUM OVER PARTİTİON BY
with aes_order_detail_seller as 
(
select a.*,b.seller_city
from public.order_detail_aes a
left join seller_aes b
on a.seller_id =b.seller_id
)
select *,
sum(quantity) over (partition by seller_city)
from aes_order_detail_seller
order by order_id, order_detail_id

--ROW NUMBER
select *, row_number() over (partition by customer_id order by order_time) as row_no
from public.orders_aes
order by customer_id, order_time;

--rank over
select *, row_number() over (partition by customer_id order by order_time) as row_no,
rank() over (partition by customer_id order by extract(month from order_time)) as rankyy
from public.orders_aes
order by customer_id, order_time;

--LAG AND LEAD
select order_id ,customer_id,order_time,
lag(order_time)over (partition by customer_id order by order_time) as gecmis_order,--parametre olarak order_id sutunu da seçilebilirdi
lead(order_id)over (partition by customer_id order by order_time) as next_order
from public.orders_aes
order by customer_id

--First value and last value

--first_value(order_id)over (partition by customer_id order by order_time) as first_order
