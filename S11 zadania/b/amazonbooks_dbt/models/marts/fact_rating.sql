select
    cast(row_number() over (order by r.rated_at, r.user_id, r.isbn) as integer) as fact_rating_id,
    r.rating,
    cast(to_char(cast(r.rated_at as date), 'YYYYMMDD') as integer) as dim_date_id,
    cast(to_char(cast(r.rated_at as time), 'HH24MISS') as integer) as dim_time_id,
    r.user_id as dim_user_id,
    r.isbn
from {{ ref('stg_ratings') }} r