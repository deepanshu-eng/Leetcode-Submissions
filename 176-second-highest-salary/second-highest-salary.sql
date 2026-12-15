-- Write your PostgreSQL query statement below
(select
    max(salary) as SecondHighestSalary
from 
    (select 
        id, 
        salary, 
        dense_rank() over (order by salary desc) as rank
        from Employee)
where rank = 2) 
