CREATE OR REPLACE VIEW silver.v_categories AS
SELECT 
    categoryid AS category_id,
    TRIM(categoryname) AS category_name
FROM bronze.categories;
CREATE OR REPLACE VIEW silver.v_suppliers AS
SELECT 
    supplierid AS supplier_id,
    TRIM(suppliername) AS supplier_name,
    TRIM(contactname) AS contact_name,
    TRIM(city) AS city,
    TRIM(country) AS country
FROM bronze.suppliers;
CREATE OR REPLACE VIEW silver.v_products AS
SELECT 
    productid AS product_id,
    TRIM(productname) AS product_name,
    supplierid AS supplier_id,
    categoryid AS category_id,
    TRIM(unit) AS product_unit,
    price AS product_price
FROM bronze.products;
CREATE OR REPLACE VIEW silver.v_customers AS
SELECT 
    customerid AS customer_id,
    TRIM(customername) AS customer_name,
    TRIM(contactname) AS contact_name,
    TRIM(address) AS address,
    TRIM(city) AS city,
    TRIM(country) AS country
FROM bronze.customers;
CREATE OR REPLACE VIEW silver.v_employees AS
SELECT 
    employeeid AS employee_id,
    TRIM(firstname) AS first_name,
    TRIM(lastname) AS last_name,
    birthdate AS birth_date
FROM bronze.employees;
CREATE OR REPLACE VIEW silver.v_shippers AS
SELECT 
    shipperid AS shipper_id,
    TRIM(shippername) AS shipper_name,
    TRIM(phone) AS contact_name
FROM bronze.shippers;
CREATE OR REPLACE VIEW silver.v_orders_enriched AS
SELECT 
    od.orderdetailid AS order_detail_id,
    o.orderid AS order_id,
    o.customerid AS customer_id,
    o.employeeid AS employee_id,
    o.shipperid AS shipper_id,
    od.productid AS product_id,
    od.quantity,
    p.product_price,
    (od.quantity * p.product_price)::DECIMAL(10,2) AS sales,
    o.orderdate AS order_date,
    DATE(o.orderdate) AS pure_date,
    EXTRACT(DAY FROM o.orderdate)::INT AS day,
    EXTRACT(WEEK FROM o.orderdate)::INT AS week,
    EXTRACT(MONTH FROM o.orderdate)::INT AS month,
    TO_CHAR(o.orderdate, 'Month') AS month_name,
    EXTRACT(QUARTER FROM o.orderdate)::INT AS quarter,
    'Q' || EXTRACT(QUARTER FROM o.orderdate)::TEXT AS quarter_name,
    EXTRACT(YEAR FROM o.orderdate)::INT AS year,
    EXTRACT(ISODOW FROM o.orderdate)::INT AS weekday,
    EXTRACT(HOUR FROM o.orderdate)::INT AS hour,
    EXTRACT(MINUTE FROM o.orderdate)::INT AS minute,
    EXTRACT(SECOND FROM o.orderdate)::INT AS second
FROM bronze.orders o
JOIN bronze.orderdetails od ON o.orderid = od.orderid
JOIN silver.v_products p ON od.productid = p.product_id;