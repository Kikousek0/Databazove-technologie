SELECT
    NULLIF(TRIM(id), '')::INT AS movie_id,
    TRIM(title) AS movie_title,
    NULLIF(TRIM(release_year), '')::INT AS release_year
FROM {{ source('bronze', 'movies') }}