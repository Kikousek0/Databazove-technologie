SELECT
    supplier_id AS idsdim_supplier,
    LEFT(supplier_name, 70) AS supplier_name,
    LEFT(contact_name, 45) AS contact_name,
    LEFT(city, 45) AS city,
    LEFT(country, 45) AS country
FROM {{ ref('stg_suppliers') }}