SELECT
    m AS idsdim_month,
    m AS month,
    TO_CHAR(TO_DATE(m::TEXT, 'MM'), 'Month') AS month_name
FROM GENERATE_SERIES(1, 12) AS m