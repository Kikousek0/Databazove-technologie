SELECT
    c.customer_id AS iddim_customer,
    LEFT(c.customer_name, 45) AS customer_name,
    LEFT(c.contact_name, 45) AS contact_name,
    LEFT(c.address, 100) AS address,
    ci.idsdim_city AS sdim_city_idsdim_city,
    co.idsdim_country AS sdim_country_idsdim_country
FROM {{ ref('stg_customers') }} c
LEFT JOIN {{ ref('sdim_city') }} ci ON ci.city_name = c.city
LEFT JOIN {{ ref('sdim_country') }} co ON co.country_name = c.country