select
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    u.gender,
    o.occupation_name as occupation,
    e.education_name as education
from {{ ref('stg_users') }} u
left join {{ ref('stg_occupations') }} o
    on u.occupation_id = o.occupation_id
left join {{ ref('stg_education_levels') }} e
    on u.education_id = e.education_id