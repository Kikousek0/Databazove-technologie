SELECT
    employee_id AS iddim_employee,
    LEFT(first_name, 45) AS first_name,
    LEFT(last_name, 45) AS last_name,
    birth_date
FROM {{ ref('stg_employees') }}