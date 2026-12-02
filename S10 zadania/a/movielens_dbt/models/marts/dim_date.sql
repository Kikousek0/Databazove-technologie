WITH distinct_dates AS (
    SELECT DISTINCT
        DATE(rated_at) AS full_date
    FROM {{ ref('stg_ratings') }}
    WHERE rated_at IS NOT NULL
)
SELECT
    TO_CHAR(full_date, 'YYYYMMDD')::INT AS date_id,
    full_date,
    EXTRACT(YEAR FROM full_date)::INT AS year,
    EXTRACT(QUARTER FROM full_date)::INT AS quarter,
    EXTRACT(MONTH FROM full_date)::INT AS month,
    TO_CHAR(full_date, 'Month') AS month_name,
    EXTRACT(DAY FROM full_date)::INT AS day,
    EXTRACT(ISODOW FROM full_date)::INT AS day_of_week,
    TO_CHAR(full_date, 'Day') AS day_name,
    CASE WHEN EXTRACT(ISODOW FROM full_date) IN (6, 7) THEN TRUE ELSE FALSE END AS is_weekend
FROM distinct_dates