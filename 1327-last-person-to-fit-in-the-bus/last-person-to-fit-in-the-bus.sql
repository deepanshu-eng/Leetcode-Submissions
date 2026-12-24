-- Write your PostgreSQL query statement below
with weight_chart as 
(
select 
    person_id, 
    person_name,
    row_number() over(order by turn) as ranked_turn,
    sum(weight) over(order by turn rows between unbounded preceding and current row) as compounding_weight
from 
    Queue
),
ranked_weights as 
(
select 
    *, 
    max(compounding_weight) over() as max_weight
from 
    weight_chart
where compounding_weight <= 1000
)
    select 
    person_name
    from ranked_weights
    where compounding_weight = max_weight
