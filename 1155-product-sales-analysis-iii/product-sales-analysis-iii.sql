-- Write your PostgreSQL query statement below
 with cte as 
 (
    select 
        product_id, 
        year, 
        dense_rank() over(partition by product_id order by year asc) as sale_year,
        quantity, 
        price 
    from 
        Sales 
 )
 select 
    product_id, 
    year as first_year, 
    quantity, 
    price 
from cte 
where sale_year = 1
    