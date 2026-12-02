SELECT
    category_id AS idsdim_category,
    LEFT(category_name, 45) AS category_name
FROM {{ ref('stg_categories') }}