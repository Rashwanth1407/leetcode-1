# Write your MySQL query statement below
select emp.name , bns.bonus 
from employee as emp
left join bonus as bns
On emp.empID = bns.empID
where bns.bonus < 1000 OR  bns.bonus IS NULL 