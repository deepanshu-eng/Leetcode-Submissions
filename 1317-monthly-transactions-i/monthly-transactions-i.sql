-- Write your PostgreSQL query statement below
with total_trans as 
(
select 
    TO_CHAR(trans_date, 'YYYY-MM') as month, 
    country,
    count(*) as trans_count, 
    sum(amount) as trans_total_amount
from Transactions
group by TO_CHAR(trans_date, 'YYYY-MM'), country
), 
approved_trans as 
(
    select 
        TO_CHAR(trans_date, 'YYYY-MM') as month, 
        country, 
        count(*) as approved_count,
        sum(amount) as approved_total_amount
    from Transactions
    where state = 'approved'
    group by TO_CHAR(trans_date, 'YYYY-MM'), country
)

select 
t.month, 
t.country, 
t.trans_count, 
coalesce(a.approved_count,0) as approved_count, 
t.trans_total_amount, 
coalesce(a.approved_total_amount, 0) as approved_total_amount
from 
total_trans t
left join 
approved_trans a
on coalesce(t.country, 'no') = coalesce(a.country, 'no') and t.month = a.month 