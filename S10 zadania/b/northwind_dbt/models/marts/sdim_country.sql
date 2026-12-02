SELECT
    ROW_NUMBER() OVER (ORDER BY country)::INT AS idsdim_country,
    LEFT(country, 45) AS country_name
FROM (
    SELECT DISTINCT country
    FROM {{ ref('stg_customers') }}
    WHERE country IS NOT NULL AND country <> ''
) t