# Write your MySQL query statement below
select unique_id , name 
from EmployeeUNI as euni
Right Join employees emp
On euni.id = emp.id