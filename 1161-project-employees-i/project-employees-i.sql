# Write your MySQL query statement below
select prj.project_id , Round(avg(emp.experience_years),2) as average_years
from project as prj
left join employee as emp
on emp.employee_id = prj.employee_id
group by prj.project_id