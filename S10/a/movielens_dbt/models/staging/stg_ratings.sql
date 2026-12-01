SELECT
    NULLIF(TRIM(id), '')::INT AS ratings_id,
    NULLIF(TRIM(user_id), '')::INT AS ratings_user_id,
    NULLIF(TRIM(movie_id), '')::INT AS ratings_movie_id,
    NULLIF(TRIM(rating), '')::NUMERIC(2, 1) AS rating,
    NULLIF(TRIM(rated_at), '')::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}