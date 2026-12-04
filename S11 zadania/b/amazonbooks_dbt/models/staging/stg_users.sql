select
    cast(trim(user_id) as integer) as user_id,
    nullif(trim(fname), '') as first_name,
    nullif(trim(lname), '') as last_name,
    cast(nullif(trim(age), '') as integer) as age,
    nullif(trim(gender), '') as gender,
    cast(nullif(trim(occupation_id), '') as integer) as occupation_id,
    cast(nullif(trim(education_id), '') as integer) as education_id
from {{ source('bronze', 'users') }}
where trim(user_id) is not null and trim(user_id) <> ''