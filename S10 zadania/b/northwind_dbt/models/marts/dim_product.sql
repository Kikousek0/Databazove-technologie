SELECT
    p.product_id AS iddim_product,
    LEFT(p.product_name, 100) AS product_name,
    LEFT(p.unit, 20) AS product_unit,
    p.supplier_id AS sdim_supplier_idsdim_supplier,
    p.category_id AS sdim_category_idsdim_category
FROM {{ ref('stg_products') }} p