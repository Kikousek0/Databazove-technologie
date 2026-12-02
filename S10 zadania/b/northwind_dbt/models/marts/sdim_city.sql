SELECT
    ROW_NUMBER() OVER (ORDER BY city)::INT AS idsdim_city,
    LEFT(city, 45) AS city_name
FROM (
    SELECT DISTINCT city
    FROM {{ ref('stg_customers') }}
    WHERE city IS NOT NULL AND city <> ''
) t