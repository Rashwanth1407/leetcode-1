# Write your MySQL query statement below
select * 
from cinema
where id%2!=0 and description !='boring'
group by id 
order by rating desc