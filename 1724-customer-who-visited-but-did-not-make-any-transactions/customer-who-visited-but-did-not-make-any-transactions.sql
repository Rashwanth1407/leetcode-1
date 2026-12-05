# Write your MySQL query statement below
Select visits.customer_id , count(visits.visit_id) as count_no_trans
from visits
left join Transactions 
On visits.visit_id = transactions.visit_id
where transactions.visit_id IS NULL
group by customer_id