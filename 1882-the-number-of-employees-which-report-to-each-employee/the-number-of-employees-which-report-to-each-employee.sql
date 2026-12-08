# Write your MySQL query statement below
select boss.employee_id , boss.name , count(peasant.reports_to) as reports_count , round(avg(case when peasant.reports_to = boss.employee_id then peasant.age end),0) as average_age  

from employees as boss
join employees as peasant
on boss.employee_id = peasant.reports_to
group by boss.employee_id 
order by boss.employee_id asc