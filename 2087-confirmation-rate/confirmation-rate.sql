# Write your MySQL query statement below
select snp.user_id , Round(avg(if(cnf.action='confirmed' , 1, 0)),2) as confirmation_rate
from signups as snp
left join confirmations as cnf
on cnf.user_id = snp.user_id
group by snp.user_id