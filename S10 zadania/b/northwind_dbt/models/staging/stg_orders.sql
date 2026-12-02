SELECT
    orderid::INT AS order_id,
    customerid::INT AS customer_id,
    employeeid::INT AS employee_id,
    orderdate::TIMESTAMP AS order_date,
    shipperid::INT AS shipper_id
FROM {{ source('bronze', 'orders') }}