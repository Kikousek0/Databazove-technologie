SELECT
    (year::TEXT || '-' || LPAD(month::TEXT, 2, '0')) AS year_month,
    total_sales,
    total_quantity
FROM dbt_reporting.rpt_sales_by_year_month
ORDER BY year, month;