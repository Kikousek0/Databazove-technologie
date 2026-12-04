select
    trim(isbn) as isbn,
    cast(trim(user_id) as integer) as user_id,
    cast(trim(rating) as double precision) as rating,
    cast(trim(datetime) as timestamp) as rated_at
from {{ source('bronze', 'ratings') }}
where trim(isbn) is not null and trim(isbn) <> ''
  and trim(user_id) is not null and trim(user_id) <> ''