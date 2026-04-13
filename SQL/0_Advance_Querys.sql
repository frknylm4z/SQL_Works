with aes_monthly_revenue as
(
select A.*, price*quantity as revenue, B.order_time, customer_id, payment_type, C.seller_city
from public.order_detail_aes A
	left join orders_aes B
	on A.order_id = B.order_id
	left join seller_aes C
	on A. seller_id = C.seller_id
),
seller_revenue as
(
	SELECT seller_city,
		SUM(revenue) AS total_revenue,
		COUNT (DISTINCT customer_id) AS distinct_cust,
		SUM(quantity) AS total_sales,
		AVG(SUM(revenue)) FILTER (WHERE seller_city IS NOT NULL) OVER () AS avg_revenue
FROM aes_monthly_revenue
GROUP BY seller_city
)
select seller_city,
		total_revenue,
		distinct_cust,
		total_sales,
		avg_revenue,
		--Case When ile değerlendirme ekleniyor
		Case 
			when total_revenue >= avg_revenue then 'Good'
			when total_revenue < avg_revenue then 'Bad'
			else 'Other'
			
		END as performance
from seller_revenue


--Ornek 2

--Her ay her müşterinin verdiği ilk 3 siparişler

with customer_sales as
(
select A.*, B.customer_id,
	extract (month from order_time) as month,
	price*quantity as revenue,
	row_number() over (partition by B.customer_id,extract (month from B.order_time) order by B.order_time) as row_num
from public.order_detail_aes A
	left join public.orders_aes B 
	ON A.order_id = B.order_id
)
select month, sum(revenue) as monthly_revenue
from customer_sales
where row_num <=3
group by month
order by month