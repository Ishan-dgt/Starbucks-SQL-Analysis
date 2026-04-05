-- Database Schema
CREATE DATABASE starbucks_sales;
USE starbucks_sales;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    store_id INT,
    product_id INT,
    customer_id INT,
    sale_date DATE,
    quantity INT,
    revenue DECIMAL(10,2),
    channel VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2),
    cost DECIMAL(10,2)
);

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    region VARCHAR(50),
    country VARCHAR(50),
    store_type VARCHAR(50),
    opening_date DATE
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    rewards_member BOOLEAN,
    signup_date DATE,
    region VARCHAR(50)
);
