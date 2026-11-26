-- ==========================================
-- SETUP: Database and Sample Tables
-- ==========================================
CREATE DATABASE IF NOT EXISTS set_ops_db;
USE set_ops_db;

DROP TABLE IF EXISTS store_a_products;
DROP TABLE IF EXISTS store_b_products;

CREATE TABLE store_a_products (
    product_id INT,
    product_name VARCHAR(50)
);

CREATE TABLE store_b_products (
    product_id INT,
    product_name VARCHAR(50)
);

-- Insert products into Store A
INSERT INTO store_a_products (product_id, product_name) VALUES 
(1, 'Laptop'),
(2, 'Mouse'),
(3, 'Keyboard'),
(4, 'Monitor');

-- Insert products into Store B (Overlaps: Mouse and Keyboard)
INSERT INTO store_b_products (product_id, product_name) VALUES 
(2, 'Mouse'),
(3, 'Keyboard'),
(5, 'Headphones'),
(6, 'Webcam');


-- ==========================================
-- 1. UNION & UNION ALL (Combine Results)
-- ==========================================
-- UNION: Combines results from both queries and automatically removes duplicate rows.
SELECT product_name FROM store_a_products
UNION
SELECT product_name FROM store_b_products;
-- Result: Laptop, Mouse, Keyboard, Monitor, Headphones, Webcam (6 unique rows)

-- UNION ALL: Combines results and keeps all duplicates.
SELECT product_name FROM store_a_products
UNION ALL
SELECT product_name FROM store_b_products;
-- Result: Includes 'Mouse' and 'Keyboard' twice (8 total rows)


-- ==========================================
-- 2. INTERSECT (Find Common Rows)
-- ==========================================
-- Returns only the rows that appear in BOTH query results (Requires MySQL 8.0.31+).
SELECT product_name FROM store_a_products
INTERSECT
SELECT product_name FROM store_b_products;
-- Result: Mouse, Keyboard (The items sold in both stores)


-- ==========================================
-- 3. EXCEPT (Find Differences)
-- ==========================================
-- Returns rows from the first query that do NOT appear in the second query (Requires MySQL 8.0.31+).
-- Note: Order matters for EXCEPT.

-- Products exclusive to Store A (Items in A that are NOT in B)
SELECT product_name FROM store_a_products
EXCEPT
SELECT product_name FROM store_b_products;
-- Result: Laptop, Monitor

-- Products exclusive to Store B (Items in B that are NOT in A)
SELECT product_name FROM store_b_products
EXCEPT
SELECT product_name FROM store_a_products;
-- Result: Headphones, Webcam