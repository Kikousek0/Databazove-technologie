with distinct_times as (
    select distinct
        cast(rated_at as time) as rated_at
    from {{ ref('stg_ratings') }}
    where rated_at is not null
)

select
    cast(to_char(rated_at, 'HH24MISS') as integer) as time_id,
    rated_at,
    cast(extract(hour from rated_at) as integer) as hour,
    cast(extract(minute from rated_at) as integer) as minute,
    cast(extract(second from rated_at) as integer) as second
from distinct_times