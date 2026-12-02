WITH dates AS (
    SELECT DISTINCT order_date::DATE AS d
    FROM {{ ref('stg_orders') }}
    WHERE order_date IS NOT NULL
)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT AS iddim_date,
    EXTRACT(DAY FROM d)::INT AS day,
    EXTRACT(WEEK FROM d)::INT AS week,
    EXTRACT(YEAR FROM d)::INT AS year,
    EXTRACT(ISODOW FROM d)::INT AS weekday,
    EXTRACT(MONTH FROM d)::INT AS sdim_month_idsdim_month,
    EXTRACT(QUARTER FROM d)::INT AS sdim_quarter_idsdim_quarter
FROM dates