# Write your MySQL query statement below
select unique_id , name 
from employees as emp
left Join EmployeeUNI as euni
On euni.id = emp.id