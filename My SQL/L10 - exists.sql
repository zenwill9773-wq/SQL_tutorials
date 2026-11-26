-- ==========================================
-- SETUP: Database and Sample Data
-- ==========================================
CREATE DATABASE IF NOT EXISTS exists_demo_db;
USE exists_demo_db;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

-- Parent Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

-- Child Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_amount DECIMAL(10, 2),
    order_date DATE,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Insert Customers
INSERT INTO customers (customer_id, customer_name, city) VALUES 
(1, 'Alice', 'New York'),
(2, 'Bob', 'Chicago'),
(3, 'Charlie', 'Los Angeles'),
(4, 'Diana', 'Houston'); -- Diana has NO orders

-- Insert Orders
INSERT INTO orders (order_id, customer_id, order_amount, order_date) VALUES 
(101, 1, 250.00, '2026-03-01'),
(102, 1, 450.00, '2026-03-05'),
(103, 2, 120.00, '2026-03-02'),
(104, 3, 890.00, '2026-03-10');


-- ==========================================
-- 1. BASIC EXISTS DEMONSTRATION
-- ==========================================
-- Find all customers who have placed at least one order.
-- Notice that the subquery references the outer table (`c.customer_id = o.customer_id`), 
-- making it a **Correlated Subquery**.

SELECT c.customer_id, c.customer_name, c.city
FROM customers c
WHERE EXISTS (
    SELECT 1 
    FROM orders o 
    WHERE o.customer_id = c.customer_id
);
-- Result: Alice, Bob, and Charlie (Diana is excluded because she has no orders).


-- ==========================================
-- 2. NOT EXISTS DEMONSTRATION
-- ==========================================
-- Find customers who have NEVER placed any orders (useful for finding inactive users or orphans).

SELECT c.customer_id, c.customer_name, c.city
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 
    FROM orders o 
    WHERE o.customer_id = c.customer_id
);
-- Result: Only Diana (since no matching rows exist in the orders table for her ID).


-- ==========================================
-- 3. EXISTS WITH CONDITIONAL FILTERING
-- ==========================================
-- Find customers who have placed at least one high-value order (amount greater than $500).

SELECT c.customer_id, c.customer_name, c.city
FROM customers c
WHERE EXISTS (
    SELECT 1 
    FROM orders o 
    WHERE o.customer_id = c.customer_id 
      AND o.order_amount > 500.00
);
-- Result: Only Charlie (his order was $890.00).