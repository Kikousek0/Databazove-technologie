CREATE DATABASE northwind_elt;

CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE bronze.categories (
    categoryid INT PRIMARY KEY,
    categoryname VARCHAR(45),
    description TEXT
);
CREATE TABLE bronze.customers (
    customerid INT PRIMARY KEY,
    customername VARCHAR(60),
    contactname VARCHAR(45),
    address VARCHAR(100),
    city VARCHAR(45),
    postalcode VARCHAR(20),
    country VARCHAR(45)
);
CREATE TABLE bronze.employees (
    employeeid INT PRIMARY KEY,
    lastname VARCHAR(45),
    firstname VARCHAR(45),
    birthdate DATE,
    photo VARCHAR(100),
    notes TEXT
);
CREATE TABLE bronze.orderdetails (
    orderdetailid INT PRIMARY KEY,
    orderid INT,
    productid INT,
    quantity INT
);
CREATE TABLE bronze.orders (
    orderid INT PRIMARY KEY,
    customerid INT,
    employeeid INT,
    orderdate TIMESTAMP,
    shipperid INT
);
CREATE TABLE bronze.products (
    productid INT PRIMARY KEY,
    productname VARCHAR(100),
    supplierid INT,
    categoryid INT,
    unit VARCHAR(50),
    price DECIMAL(8, 2)
);
CREATE TABLE bronze.shippers (
    shipperid INT PRIMARY KEY,
    shippername VARCHAR(60),
    phone VARCHAR(30)
);
CREATE TABLE bronze.suppliers (
    supplierid INT PRIMARY KEY,
    suppliername VARCHAR(70),
    contactname VARCHAR(45),
    address VARCHAR(100),
    city VARCHAR(45),
    postalcode VARCHAR(20),
    country VARCHAR(45),
    phone VARCHAR(30)
);
COPY bronze.categories FROM 'C:/Northwind/categories.csv' DELIMITER ';' CSV HEADER;
COPY bronze.customers FROM 'C:/Northwind/customers.csv' DELIMITER ';' CSV HEADER;
COPY bronze.employees FROM 'C:/Northwind/employees.csv' DELIMITER ';' CSV HEADER;
COPY bronze.orderdetails FROM 'C:/Northwind/orderdetails.csv' DELIMITER ';' CSV HEADER;
COPY bronze.orders FROM 'C:/Northwind/orders.csv' DELIMITER ';' CSV HEADER;
COPY bronze.products FROM 'C:/Northwind/products.csv' DELIMITER ';' CSV HEADER;
COPY bronze.shippers FROM 'C:/Northwind/shippers.csv' DELIMITER ';' CSV HEADER;
COPY bronze.suppliers FROM 'C:/Northwind/suppliers.csv' DELIMITER ';' CSV HEADER;