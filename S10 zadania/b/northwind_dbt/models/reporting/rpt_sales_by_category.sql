SELECT
    sc.category_name,
    SUM(f.sales)::DECIMAL(12, 2) AS total_sales,
    SUM(f.quantity)::INT AS total_quantity,
    COUNT(*)::INT AS order_lines
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dim_product') }} dp
    ON dp.iddim_product = f.dim_product_iddim_product
JOIN {{ ref('sdim_category') }} sc
    ON sc.idsdim_category = dp.sdim_category_idsdim_category
GROUP BY sc.category_name
ORDER BY total_sales DESC