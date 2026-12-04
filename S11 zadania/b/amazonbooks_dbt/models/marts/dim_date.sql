with distinct_dates as (
    select distinct
        cast(rated_at as date) as rated_date
    from {{ ref('stg_ratings') }}
    where rated_at is not null
)

select
    cast(to_char(rated_date, 'YYYYMMDD') as integer) as date_id,
    cast(extract(day from rated_date) as integer) as day,
    cast(extract(week from rated_date) as integer) as week,
    cast(extract(month from rated_date) as integer) as month,
    cast(extract(year from rated_date) as integer) as year,
    cast(extract(isodow from rated_date) as integer) as day_in_week,
    cast(extract(quarter from rated_date) as integer) as quarter
from distinct_dates