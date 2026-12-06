# Write your MySQL query statement below
select prc.product_id , coalesce(round(Sum(uns.units*prc.price)/sum(uns.units),2),0) as average_price
from prices as prc
left join unitsSold as uns
On prc.product_id = uns.product_id
AND uns.purchase_date BETWEEN prc.start_date and prc.end_date
group by prc.product_id


