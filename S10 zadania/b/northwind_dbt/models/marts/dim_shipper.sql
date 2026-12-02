SELECT
    shipper_id AS iddim_shipper,
    LEFT(shipper_name, 60) AS shipper_name,
    LEFT(phone, 45) AS contact_name
FROM {{ ref('stg_shippers') }}