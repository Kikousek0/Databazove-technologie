SELECT
    sco.country_name,
    SUM(f.sales)::DECIMAL(12, 2) AS total_sales,
    SUM(f.quantity)::INT AS total_quantity,
    COUNT(*)::INT AS order_lines
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_customer') }} dc
    ON dc.iddim_customer = f.dim_customer_iddim_customer
JOIN {{ ref('sdim_country') }} sco
    ON sco.idsdim_country = dc.sdim_country_idsdim_country
GROUP BY sco.country_name
ORDER BY total_sales DESC