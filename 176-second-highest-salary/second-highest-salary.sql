# Write your MySQL query statement below
With rankedsalaries as (
    select id, salary,
    dense_rank() over (order by salary desc) as rnk
    from employee
)

select max(salary) as SecondHighestSalary
from rankedsalaries
where rnk =2

