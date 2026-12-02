SELECT
    category_name,
    total_sales,
    total_quantity
FROM dbt_reporting.rpt_sales_by_category
ORDER BY total_sales DESC;