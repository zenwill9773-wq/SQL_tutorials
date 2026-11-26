-- ==========================================
-- SETUP: Create a dedicated database
-- ==========================================
CREATE DATABASE IF NOT EXISTS ref_integrity_db;
USE ref_integrity_db;

-- Clean up previous runs
DROP TABLE IF EXISTS orders_set_null;
DROP TABLE IF EXISTS orders_cascade;
DROP TABLE IF EXISTS orders_restrict;
DROP TABLE IF EXISTS customers;

-- Create the parent table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- Insert parent sample data
INSERT INTO customers (customer_id, customer_name) VALUES 
(1, 'Alice'), 
(2, 'Bob');


-- ==========================================
-- 1. RESTRICT / NO ACTION (Default Behavior)
-- ==========================================
-- Rejects any update or delete on the parent table if child rows reference it.

CREATE TABLE orders_restrict (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50),
    customer_id INT,
    CONSTRAINT fk_restrict_customer
        FOREIGN KEY (customer_id) 
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
) ENGINE=InnoDB;

INSERT INTO orders_restrict (order_id, product_name, customer_id) 
VALUES (101, 'Laptop', 1);

-- FAILURE TEST (Uncomment to see error):
-- MySQL will block this delete because customer 1 has an active order in orders_restrict.
-- DELETE FROM customers WHERE customer_id = 1;


-- ==========================================
-- 2. CASCADE ACTION
-- ==========================================
-- Automatically deletes or updates matching child rows when the parent row is deleted or updated.

CREATE TABLE orders_cascade (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50),
    customer_id INT,
    CONSTRAINT fk_cascade_customer
        FOREIGN KEY (customer_id) 
        REFERENCES customers(customer_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO orders_cascade (order_id, product_name, customer_id) 
VALUES (201, 'Phone', 1);

-- Verify child exists
SELECT * FROM orders_cascade WHERE customer_id = 1;

-- SUCCESS ACTION: Delete parent customer 1
DELETE FROM customers WHERE customer_id = 1;

-- Verification: The child order for customer 1 is automatically deleted (cascaded)
SELECT * FROM orders_cascade;


-- ==========================================
-- 3. SET NULL ACTION
-- ==========================================
-- Sets the foreign key column in the child table to NULL when the parent row is deleted or updated.
-- (Note: The child foreign key column MUST allow NULL values).

CREATE TABLE orders_set_null (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50),
    customer_id INT NULL,                 -- Must be nullable!
    CONSTRAINT fk_set_null_customer
        FOREIGN KEY (customer_id) 
        REFERENCES customers(customer_id)
        ON DELETE SET NULL
        ON UPDATE SET NULL
) ENGINE=InnoDB;

-- Re-insert a parent customer for testing (ID 2 is still there, let's add customer 3)
INSERT INTO customers (customer_id, customer_name) VALUES (3, 'Charlie');

INSERT INTO orders_set_null (order_id, product_name, customer_id) 
VALUES (301, 'Monitor', 3);

-- Verify initial link
SELECT * FROM orders_set_null;

-- SUCCESS ACTION: Delete parent customer 3
DELETE FROM customers WHERE customer_id = 3;

-- Verification: customer_id in orders_set_null is automatically changed to NULL instead of failing or deleting the order
SELECT * FROM orders_set_null;