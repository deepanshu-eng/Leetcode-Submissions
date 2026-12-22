-- Write your PostgreSQL query statement below
with max_dept_salary as (
    select 
        e.id, 
        e.name as Employee, 
        e.salary as Salary,
        d.name as Department, 
        max(salary) over(partition by d.name) as max_dept_salary  
    from 
        Employee e
    inner join 
        Department d 
    on e.departmentId = d.id 
)

select 
    Department, 
    Employee, 
    Salary
from max_dept_salary
where Salary = max_dept_salary
