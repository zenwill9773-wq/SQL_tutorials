-- ==========================================
-- SETUP: Database and Sample Data
-- ==========================================
CREATE DATABASE IF NOT EXISTS store_db;
USE store_db;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50),
    category VARCHAR(50),
    region VARCHAR(50),
    amount DECIMAL(10, 2),
    order_date DATE
);

-- Insert sample data
INSERT INTO orders (customer_name, category, region, amount, order_date) VALUES
('Alice', 'Electronics', 'North', 1200.00, '2026-01-10'),
('Bob', 'Clothing', 'South', 150.00, '2026-01-12'),
('Charlie', 'Electronics', 'North', 800.00, '2026-01-15'),
('Diana', 'Furniture', 'East', 450.00, '2026-02-01'),
('Ethan', 'Clothing', 'West', 200.00, '2026-02-05'),
('Fay', 'Electronics', 'South', 1100.00, '2026-02-10'),
('Grace', 'Furniture', 'East', 600.00, '2026-02-15'),
('Hank', 'Clothing', 'North', 75.00, '2026-02-20');


-- ==========================================
-- 1. FROM CLAUSE
-- ==========================================
-- Specifies the table(s) you are retrieving data from.
SELECT * 
FROM orders;


-- ==========================================
-- 2. WHERE CLAUSE
-- ==========================================
-- Filters rows based on a specified condition before any grouping or calculations.
SELECT order_id, customer_name, amount 
FROM orders 
WHERE amount > 500.00;


-- ==========================================
-- 3. GROUP BY CLAUSE
-- ==========================================
-- Groups rows that have the same values into summary rows (often used with aggregate functions).
SELECT category, SUM(amount) AS total_sales
FROM orders
GROUP BY category;


-- ==========================================
-- 4. HAVING CLAUSE
-- ==========================================
-- Filters groups created by GROUP BY (used when you need to apply a condition on aggregate results).
SELECT category, SUM(amount) AS total_sales
FROM orders
GROUP BY category
HAVING total_sales > 1500.00;


-- ==========================================
-- 5. DISTINCT CLAUSE
-- ==========================================
-- Eliminates duplicate rows from the result set to return only unique values.
SELECT DISTINCT region 
FROM orders;


-- ==========================================
-- 6. ORDER BY CLAUSE
-- ==========================================
-- Sorts the result set in ascending (ASC) or descending (DESC) order.
SELECT customer_name, amount, order_date
FROM orders
ORDER BY amount DESC;


-- ==========================================
-- 7. LIMIT CLAUSE
-- ==========================================
-- Restricts the number of rows returned by the query (great for pagination or top-N reports).
SELECT order_id, customer_name, amount
FROM orders
ORDER BY amount DESC
LIMIT 3;


-- ==========================================
-- 8. PUTTING IT ALL TOGETHER (Clause Execution Order)
-- ==========================================
-- This query combines multiple clauses. 
-- Notice the strict logical order: FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY -> LIMIT
SELECT 
    region, 
    COUNT(order_id) AS order_count, 
    SUM(amount) AS regional_revenue
FROM orders
WHERE order_date >= '2026-01-01'          -- 1. Filter rows first
GROUP BY region                          -- 2. Group the filtered rows
HAVING regional_revenue > 500.00         -- 3. Filter the aggregated groups
ORDER BY regional_revenue DESC           -- 4. Sort the final groups
LIMIT 2;                                 -- 5. Restrict output rows