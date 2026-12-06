# Write your MySQL query statement below
select prj.project_id , Round(SUM(emp.experience_years)/count(emp.experience_years),2) as average_years
from employee as emp
right join project as prj
on emp.employee_id = prj.employee_id
group by prj.project_id