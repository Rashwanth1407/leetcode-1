# Write your MySQL query statement below
select tmpT.id from weather as tmpT
join weather tmpY
On tmpT.recordDate = tmpY.recordDate + INTERVAL 1 DAY
where (tmpT.temperature > tmpY.temperature)


