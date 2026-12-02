SELECT
    dd.year,
    sm.month,
    TRIM(sm.month_name) AS month_name,
    SUM(f.sales)::DECIMAL(12, 2) AS total_sales,
    SUM(f.quantity)::INT AS total_quantity
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_date') }} dd
    ON dd.iddim_date = f.dim_date_iddim_date
JOIN {{ ref('sdim_month') }} sm
    ON sm.idsdim_month = dd.sdim_month_idsdim_month
GROUP BY
    dd.year,
    sm.month,
    sm.month_name
ORDER BY
    dd.year,
    sm.month