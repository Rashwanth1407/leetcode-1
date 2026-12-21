# Write your MySQL query statement below

with rankedsalaries as (
    select dept.name as Department ,emp.name as Employee , emp.salary as Salary , 
    dense_rank() over (partition by emp.departmentId order by emp.salary desc) as rnk
    from employee as emp
    join department as dept 
    on dept.id = emp.departmentId
)
select Department , Employee , Salary
from rankedsalaries
where rnk <= 3 
