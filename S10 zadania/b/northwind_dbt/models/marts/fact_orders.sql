SELECT
    od.order_detail_id AS idfact_orders,
    od.quantity::INT AS quantity,
    p.price::DECIMAL(8, 2) AS product_price,
    (od.quantity * p.price)::DECIMAL(10, 2) AS sales,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS dim_date_iddim_date,
    (
        EXTRACT(HOUR FROM o.order_date)::INT * 10000 +
        EXTRACT(MINUTE FROM o.order_date)::INT * 100 +
        EXTRACT(SECOND FROM o.order_date)::INT
    )::INT AS dim_time_iddim_time,
    o.employee_id AS dim_employee_iddim_employee,
    od.product_id AS dim_product_iddim_product,
    o.customer_id AS dim_customer_iddim_customer,
    o.shipper_id AS dim_shipper_iddim_shipper
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('stg_products') }} p ON p.product_id = od.product_id