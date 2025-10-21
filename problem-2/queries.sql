-- ============================================
-- Problem 2: Online Store Inventory and Orders System
-- ============================================
-- Author: Brandon Maloney
-- Date: 2025-10-21
-- Description: Creates tables, inserts data, and performs required queries
-- ============================================

-- Drop tables if re-running
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;


-- 1. Create Tables

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date DATE
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    PRIMARY KEY (order_id, product_id)
);


-- 2. Insert Data

INSERT INTO products (product_name, price, stock_quantity) VALUES
('Laptop', 999.99, 10),
('Headphones', 79.99, 25),
('Keyboard', 49.99, 20),
('Mouse', 29.99, 30),
('Monitor', 199.99, 15);

INSERT INTO customers (first_name, last_name, email) VALUES
('Ava', 'Wilson', 'ava.wilson@example.com'),
('Liam', 'Johnson', 'liam.johnson@example.com'),
('Noah', 'Martinez', 'noah.martinez@example.com'),
('Emma', 'Thompson', 'emma.thompson@example.com');

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2025-10-01'),
(1, '2025-10-02'),
(2, '2025-10-03'),
(3, '2025-10-04'),
(4, '2025-10-05');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(2, 4, 1),
(3, 5, 2),
(3, 1, 1),
(4, 2, 1),
(4, 3, 2),
(5, 4, 1),
(5, 5, 1);


-- 3. Queries

-- a) Retrieve names and stock quantities of all products
SELECT product_name, stock_quantity FROM products;

-- b) Retrieve product names and quantities for one of the orders (e.g., Order ID 1)
SELECT p.product_name, oi.quantity
FROM order_items oi
JOIN products p ON oi.product_id = p.id
WHERE oi.order_id = 1;

-- c) Retrieve all orders placed by a specific customer (e.g., Ava Wilson)
SELECT 
    o.id AS order_id,
    oi.product_id,
    oi.quantity
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN customers c ON o.customer_id = c.id
WHERE c.first_name = 'Ava' AND c.last_name = 'Wilson';


-- 4. Update Data

-- Simulate reducing stock for Order ID 1
UPDATE products
SET stock_quantity = stock_quantity - oi.quantity
FROM order_items oi
WHERE products.id = oi.product_id AND oi.order_id = 1;


-- 5. Delete Data

-- Remove Order ID 5 and its items
DELETE FROM order_items WHERE order_id = 5;
DELETE FROM orders WHERE id = 5;
