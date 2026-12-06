select DATE_FORMAT(trans_date, '%Y-%m') as month , country , count(id) as trans_count , count(case when state = 'approved' then state else null end)  as approved_count, SUM(amount) as trans_total_amount,SUM( case when state = 'approved' then amount else 0 end)  as approved_total_amount  
from transactions
group by month , country