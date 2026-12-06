# Write your MySQL query statement below
select query_name , round(avg(rating * 1.0/position),2) as quality , round(AVG(Case when rating<3 then 100 else 0 end),2) as poor_query_percentage
from queries 
group by query_name