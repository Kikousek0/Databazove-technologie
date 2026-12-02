WITH times AS (
    SELECT DISTINCT
        EXTRACT(HOUR FROM order_date)::INT AS h,
        EXTRACT(MINUTE FROM order_date)::INT AS m,
        EXTRACT(SECOND FROM order_date)::INT AS s
    FROM {{ ref('stg_orders') }}
    WHERE order_date IS NOT NULL
)
SELECT
    (h * 10000 + m * 100 + s)::INT AS iddim_time,
    s AS second,
    m AS minute,
    h AS hour,
    CASE
        WHEN h BETWEEN 0 AND 5 THEN 1
        WHEN h BETWEEN 6 AND 11 THEN 2
        WHEN h BETWEEN 12 AND 17 THEN 3
        ELSE 4
    END AS sdim_daypart_idsdim_daypart,
    h AS sdim_hour_idsdim_hour
FROM times