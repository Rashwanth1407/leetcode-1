# Write your MySQL query statement below
select product_name , year , price 
from Sales 
join product as pd
On sales.product_id = pd.product_id