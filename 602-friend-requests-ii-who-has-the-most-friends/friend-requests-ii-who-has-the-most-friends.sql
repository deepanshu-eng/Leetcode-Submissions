with users as 
(
    select 
        requester_id as user_id
    from RequestAccepted 

    union all 

    select 
        accepter_id as user_id
    from RequestAccepted 
), 
friend_count as
(
select 
    user_id, 
    count(*) as num_of_friends, 
    max(count(*)) over() as max_friends
from 
    users 
group by 
    user_id
)
select 
    user_id as id, 
    num_of_friends as num
from friend_count
where num_of_friends = max_friends
