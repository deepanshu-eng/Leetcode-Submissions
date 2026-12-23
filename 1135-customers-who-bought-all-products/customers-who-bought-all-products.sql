-- Write your PostgreSQL query statement below
with distinct_orders as 
(
select 
    distinct 
    customer_id, 
    product_key 
from 
    Customer
)
select 
    customer_id 
from 
    distinct_orders
group by customer_id 
having count(*) = (select count(*) from Product)