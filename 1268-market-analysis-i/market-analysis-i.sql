-- Write your PostgreSQL query statement below
select 
    u.user_id as buyer_id, 
    max(u.join_date) as join_date,
    count(o.order_id) as orders_in_2019
from 
    Users u
    left join 
    (select 
        order_id, 
        buyer_id
    from Orders where date_trunc('Year', order_date) = '2019-01-01') o
    on o.buyer_id = u.user_id
group by u.user_id 
order by buyer_id