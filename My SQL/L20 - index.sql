-- ==========================================
-- SETUP: Database and Sample Table
-- ==========================================
CREATE DATABASE IF NOT EXISTS index_demo_db;
USE index_demo_db;

DROP TABLE IF EXISTS customers;

-- Create table with a primary key (which is automatically indexed)
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    bio TEXT
);

-- Insert sample data
INSERT INTO customers (first_name, last_name, email, city, bio) VALUES 
('Alice', 'Smith', 'alice.smith@email.com', 'New York', 'Software engineer who loves database tuning.'),
('Bob', 'Jones', 'bob.jones@email.com', 'Chicago', 'Data analyst interested in reporting tools.'),
('Charlie', 'Brown', 'charlie.brown@email.com', 'New York', 'System administrator managing Linux servers.'),
('Diana', 'Prince', 'diana.prince@email.com', 'Houston', 'Security specialist and cloud architect.');

-- ==========================================
-- 1. Creating a Standard Index (INDEX / KEY)
-- ==========================================
-- Create an index on the last_name column
CREATE INDEX idx_lastname ON customers(last_name);

-- Alternatively, you can add an index using ALTER TABLE:
-- ALTER TABLE customers ADD INDEX idx_city (city);

-- Test query using the indexed column
SELECT * FROM customers WHERE last_name = 'Smith';

-- ==========================================
-- 2. Creating a Unique Index (UNIQUE INDEX)
-- ==========================================
-- Create a unique index on the email column
CREATE UNIQUE INDEX idx_unique_email ON customers(email);

-- SUCCESS: Inserting a unique email works fine
INSERT INTO customers (first_name, last_name, email, city, bio) 
VALUES ('Evan', 'Wright', 'evan.wright@email.com', 'Seattle', 'DevOps engineer.');

-- FAILURE TEST (Uncomment to see error):
-- MySQL will reject this because 'alice.smith@email.com' already exists in the unique index
-- INSERT INTO customers (first_name, last_name, email, city, bio) 
-- VALUES ('Duplicate', 'Alice', 'alice.smith@email.com', 'Boston', 'Testing duplicate email.');

-- ==========================================
-- 3. Creating a Composite (Multi-Column) Index
-- ==========================================
-- Create a composite index on city and last_name
CREATE INDEX idx_city_lastname ON customers(city, last_name);

-- This query efficiently utilizes the composite index because it matches the left-to-right order
SELECT * FROM customers 
WHERE city = 'New York' AND last_name = 'Smith';

-- ==========================================
-- 4. Creating a FULLTEXT Index
-- ==========================================
-- Create a FULLTEXT index on the bio text column
CREATE FULLTEXT INDEX idx_bio_fulltext ON customers(bio);

-- Query using FULLTEXT search to find customers interested in 'database'
SELECT customer_id, first_name, bio
FROM customers
WHERE MATCH(bio) AGAINST('database' IN NATURAL LANGUAGE MODE);

-- ==========================================
-- 5. Analyzing Query Performance with EXPLAIN
-- ==========================================
-- Run EXPLAIN before your query to inspect performance metrics
EXPLAIN 
SELECT * FROM customers 
WHERE last_name = 'Jones';

-- Look at the 'key' column in the output: it should display 'idx_lastname', 
-- confirming that MySQL successfully used our index instead of scanning all rows.

-- ==========================================
-- 6. Dropping an Index
-- ==========================================
-- Drop the single-column index
ALTER TABLE customers DROP INDEX idx_lastname;

-- Drop the composite index
ALTER TABLE customers DROP INDEX idx_city_lastname;

