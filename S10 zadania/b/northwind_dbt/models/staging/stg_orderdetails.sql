SELECT
    orderdetailid::INT AS order_detail_id,
    orderid::INT AS order_id,
    productid::INT AS product_id,
    quantity::INT AS quantity
FROM {{ source('bronze', 'orderdetails') }}