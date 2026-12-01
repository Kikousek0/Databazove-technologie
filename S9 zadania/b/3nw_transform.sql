CREATE TABLE gold.sdim_category (
    idsdim_category SERIAL PRIMARY KEY,
    category_name VARCHAR(45) UNIQUE
);
CREATE TABLE gold.sdim_supplier (
    idsdim_supplier SERIAL PRIMARY KEY,
    supplier_name VARCHAR(70),
    contact_name VARCHAR(45),
    city VARCHAR(45),
    country VARCHAR(45)
);
CREATE TABLE gold.dim_product (
    iddim_product INT PRIMARY KEY,
    product_name VARCHAR(100),
    product_unit VARCHAR(20),
    sdim_supplier_idsdim_supplier INT REFERENCES gold.sdim_supplier(idsdim_supplier),
    sdim_category_idsdim_category INT REFERENCES gold.sdim_category(idsdim_category)
);
CREATE TABLE gold.sdim_city (
    idsdim_city SERIAL PRIMARY KEY,
    city_name VARCHAR(45) UNIQUE
);
CREATE TABLE gold.sdim_country (
    idsdim_country SERIAL PRIMARY KEY,
    country_name VARCHAR(45) UNIQUE
);
CREATE TABLE gold.dim_customer (
    iddim_customer INT PRIMARY KEY,
    customer_name VARCHAR(45),
    contact_name VARCHAR(45),
    address VARCHAR(45),
    sdim_city_idsdim_city INT REFERENCES gold.sdim_city(idsdim_city),
    sdim_country_idsdim_country INT REFERENCES gold.sdim_country(idsdim_country)
);
CREATE TABLE gold.dim_employee (
    iddim_employee INT PRIMARY KEY,
    first_name VARCHAR(45),
    last_name VARCHAR(45),
    birth_date DATE
);
CREATE TABLE gold.dim_shipper (
    iddim_shipper INT PRIMARY KEY,
    shipper_name VARCHAR(60),
    contact_name VARCHAR(45)
);
CREATE TABLE gold.sdim_month (
    idsdim_month SERIAL PRIMARY KEY,
    month INT UNIQUE,
    month_name VARCHAR(45)
);
CREATE TABLE gold.sdim_quarter (
    idsdim_quarter SERIAL PRIMARY KEY,
    quarter INT UNIQUE,
    quarter_name VARCHAR(45)
);
CREATE TABLE gold.dim_date (
    iddim_date SERIAL PRIMARY KEY,
    day INT,
    week INT,
    year INT,
    weekday INT,
    sdim_month_idsdim_month INT REFERENCES gold.sdim_month(idsdim_month),
    sdim_quarter_idsdim_quarter INT REFERENCES gold.sdim_quarter(idsdim_quarter),
    UNIQUE(day, week, year, weekday, sdim_month_idsdim_month)
);
CREATE TABLE gold.sdim_daypart (
    idsdim_daypart SERIAL PRIMARY KEY,
    part_of_the_day VARCHAR(45) UNIQUE
);
CREATE TABLE gold.sdim_hour (
    idsdim_hour SERIAL PRIMARY KEY,
    hour INT UNIQUE,
    hour_12 INT,
    am_pm VARCHAR(2)
);
CREATE TABLE gold.dim_time (
    iddim_time SERIAL PRIMARY KEY,
    second INT,
    minute INT,
    hour INT,
    sdim_daypart_idsdim_daypart INT REFERENCES gold.sdim_daypart(idsdim_daypart),
    sdim_hour_idsdim_hour INT REFERENCES gold.sdim_hour(idsdim_hour),
    UNIQUE(second, minute, hour)
);
CREATE TABLE gold.fact_orders (
    idfact_orders INT PRIMARY KEY,
    quantity INT,
    product_price DECIMAL(8,2),
    sales DECIMAL(10,2),
    dim_date_iddim_date INT REFERENCES gold.dim_date(iddim_date),
    dim_time_iddim_time INT REFERENCES gold.dim_time(iddim_time),
    dim_employee_iddim_employee INT REFERENCES gold.dim_employee(iddim_employee),
    dim_product_iddim_product INT REFERENCES gold.dim_product(iddim_product),
    dim_customer_iddim_customer INT REFERENCES gold.dim_customer(iddim_customer),
    dim_shipper_iddim_shipper INT REFERENCES gold.dim_shipper(iddim_shipper)
);
INSERT INTO gold.sdim_category (idsdim_category, category_name)
SELECT DISTINCT category_id, category_name FROM silver.v_categories;

INSERT INTO gold.sdim_supplier (idsdim_supplier, supplier_name, contact_name, city, country)
SELECT DISTINCT supplier_id, supplier_name, contact_name, city, country FROM silver.v_suppliers;

INSERT INTO gold.dim_product (iddim_product, product_name, product_unit, sdim_supplier_idsdim_supplier, sdim_category_idsdim_category)
SELECT 
    product_id, 
    product_name, 
    LEFT(product_unit, 20), 
    supplier_id, 
    category_id
FROM silver.v_products;
INSERT INTO gold.sdim_city (city_name)
SELECT DISTINCT city FROM silver.v_customers WHERE city IS NOT NULL;

INSERT INTO gold.sdim_country (country_name)
SELECT DISTINCT country FROM silver.v_customers WHERE country IS NOT NULL;

INSERT INTO gold.dim_customer (iddim_customer, customer_name, contact_name, address, sdim_city_idsdim_city, sdim_country_idsdim_country)
SELECT 
    c.customer_id,
    LEFT(c.customer_name, 45),
    LEFT(c.contact_name, 45),
    LEFT(c.address, 45),
    ci.idsdim_city,
    co.idsdim_country
FROM silver.v_customers c
LEFT JOIN gold.sdim_city ci ON c.city = ci.city_name
LEFT JOIN gold.sdim_country co ON c.country = co.country_name;
INSERT INTO gold.dim_employee (iddim_employee, first_name, last_name, birth_date)
SELECT employee_id, first_name, last_name, birth_date FROM silver.v_employees;

INSERT INTO gold.dim_shipper (iddim_shipper, shipper_name, contact_name)
SELECT shipper_id, shipper_name, contact_name FROM silver.v_shippers;

INSERT INTO gold.sdim_month (month, month_name)
SELECT DISTINCT month, TRIM(month_name) FROM silver.v_orders_enriched;

INSERT INTO gold.sdim_quarter (quarter, quarter_name)
SELECT DISTINCT quarter, quarter_name FROM silver.v_orders_enriched;

INSERT INTO gold.dim_date (day, week, year, weekday, sdim_month_idsdim_month, sdim_quarter_idsdim_quarter)
SELECT DISTINCT 
    o.day,
    o.week,
    o.year,
    o.weekday,
    m.idsdim_month,
    q.idsdim_quarter
FROM silver.v_orders_enriched o
JOIN gold.sdim_month m ON o.month = m.month
JOIN gold.sdim_quarter q ON o.quarter = q.quarter;
INSERT INTO gold.sdim_daypart (part_of_the_day) VALUES 
('Ráno'), ('Dopoludnie'), ('Popoludnie'), ('Večer'), ('Noc');

INSERT INTO gold.sdim_hour (hour, hour_12, am_pm)
SELECT DISTINCT 
    hour,
    CASE WHEN hour % 12 = 0 THEN 12 ELSE hour % 12 END,
    CASE WHEN hour < 12 THEN 'AM' ELSE 'PM' END
FROM silver.v_orders_enriched;

INSERT INTO gold.dim_time (second, minute, hour, sdim_daypart_idsdim_daypart, sdim_hour_idsdim_hour)
SELECT DISTINCT 
    o.second,
    o.minute,
    o.hour,
    dp.idsdim_daypart,
    h.idsdim_hour
FROM silver.v_orders_enriched o
JOIN gold.sdim_hour h ON o.hour = h.hour
JOIN gold.sdim_daypart dp ON dp.part_of_the_day = 
    CASE 
        WHEN o.hour BETWEEN 6 AND 8 THEN 'Ráno'
        WHEN o.hour BETWEEN 9 AND 11 THEN 'Dopoludnie'
        WHEN o.hour BETWEEN 12 AND 17 THEN 'Popoludnie'
        WHEN o.hour BETWEEN 18 AND 21 THEN 'Večer'
        ELSE 'Noc'
    END;
INSERT INTO gold.fact_orders (
    idfact_orders, quantity, product_price, sales, 
    dim_date_iddim_date, dim_time_iddim_time, 
    dim_employee_iddim_employee, dim_product_iddim_product, 
    dim_customer_iddim_customer, dim_shipper_iddim_shipper
)
SELECT 
    o.order_detail_id,
    o.quantity,
    o.product_price,
    o.sales,
    d.iddim_date,
    t.iddim_time,
    o.employee_id,
    o.product_id,
    o.customer_id,
    o.shipper_id
FROM silver.v_orders_enriched o
JOIN gold.sdim_month m ON o.month = m.month
JOIN gold.dim_date d ON o.day = d.day AND o.year = d.year AND d.sdim_month_idsdim_month = m.idsdim_month
JOIN gold.dim_time t ON o.hour = t.hour AND o.minute = t.minute AND o.second = t.second;