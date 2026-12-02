WITH distinct_times AS (
    SELECT DISTINCT
        DATE_TRUNC('second', rated_at)::TIME AS full_time
    FROM {{ ref('stg_ratings') }}
    WHERE rated_at IS NOT NULL
)
SELECT
    (EXTRACT(HOUR FROM full_time) * 10000
     + EXTRACT(MINUTE FROM full_time) * 100
     + EXTRACT(SECOND FROM full_time))::INT AS time_id,
    full_time,
    EXTRACT(HOUR FROM full_time)::INT AS hour,
    EXTRACT(MINUTE FROM full_time)::INT AS minute,
    EXTRACT(SECOND FROM full_time)::INT AS second,
    CASE
        WHEN EXTRACT(HOUR FROM full_time) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM full_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN EXTRACT(HOUR FROM full_time) BETWEEN 18 AND 22 THEN 'Evening'
        ELSE 'Night'
    END AS time_of_day
FROM distinct_times