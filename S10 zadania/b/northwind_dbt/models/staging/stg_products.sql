SELECT
    productid::INT AS product_id,
    TRIM(productname) AS product_name,
    supplierid::INT AS supplier_id,
    categoryid::INT AS category_id,
    TRIM(unit) AS unit,
    price::DECIMAL(8, 2) AS price
FROM {{ source('bronze', 'products') }}