select
    cast(trim(occupation_id) as integer) as occupation_id,
    nullif(trim(name), '') as occupation_name
from {{ source('bronze', 'occupations') }}
where trim(occupation_id) is not null and trim(occupation_id) <> ''