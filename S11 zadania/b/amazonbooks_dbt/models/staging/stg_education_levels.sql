select
    cast(trim(education_id) as integer) as education_id,
    nullif(trim(name), '') as education_name
from {{ source('bronze', 'education_levels') }}
where trim(education_id) is not null and trim(education_id) <> ''