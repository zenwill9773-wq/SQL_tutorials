-- ==========================================
-- SETUP: Database and Test Table
-- ==========================================
CREATE DATABASE IF NOT EXISTS operator_demo_db;
USE operator_demo_db;

DROP TABLE IF EXISTS demo_items;

CREATE TABLE demo_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(50),
    quantity INT,
    price DECIMAL(10, 2),
    discount_rate DECIMAL(3, 2),
    category_code INT,
    description VARCHAR(100)
);

-- Insert sample data
INSERT INTO demo_items (item_name, quantity, price, discount_rate, category_code, description) VALUES
('Laptop', 5, 1200.00, 0.10, 1, 'High-end gaming laptop'),
('Mouse', 50, 25.50, 0.05, 2, 'Wireless optical mouse'),
('Keyboard', 30, 75.00, 0.15, 2, 'Mechanical RGB keyboard'),
('Monitor', 10, 300.00, NULL, 1, '27-inch 4K UHD monitor'),
('USB Cable', 100, 10.00, 0.00, 3, 'Type-C fast charging cable');


-- ==========================================
-- 1. ARITHMETIC OPERATORS (+, -, *, /, DIV, %, MOD)
-- ==========================================
SELECT 
    item_name,
    price,
    price + 10 AS price_plus_ten,          -- Addition
    price - 5 AS price_minus_five,        -- Subtraction
    price * 2 AS double_price,            -- Multiplication
    price / 2 AS half_price,              -- Division
    price DIV 3 AS integer_division,      -- Integer Division (drops remainder)
    quantity % 3 AS modulus_remainder     -- Modulus (remainder using %)
FROM demo_items;


-- ==========================================
-- 2. COMPARISON OPERATORS 
-- ==========================================

-- Standard comparisons (=, <>, !=, <, >, <=, >=)
SELECT * FROM demo_items WHERE price > 50.00;
SELECT * FROM demo_items WHERE quantity != 50;

-- Null-Safe Equal (<=>) : Safely compares values including NULLs
SELECT * FROM demo_items WHERE discount_rate <=> NULL;

-- BETWEEN ... AND : Checks if a value is within a range (inclusive)
SELECT * FROM demo_items WHERE price BETWEEN 20.00 AND 100.00;

-- IN (...) : Checks if a value matches any value in a list
SELECT * FROM demo_items WHERE category_code IN (1, 3);

-- LIKE : Pattern matching using wildcards (% and _)
SELECT * FROM demo_items WHERE item_name LIKE '%o%'; -- Contains letter 'o'

-- REGEXP : Pattern matching using Regular Expressions
SELECT * FROM demo_items WHERE item_name REGEXP '^[LM]'; -- Starts with L or M

-- IS NULL / IS NOT NULL : Checks for NULL values
SELECT * FROM demo_items WHERE discount_rate IS NULL;
SELECT * FROM demo_items WHERE discount_rate IS NOT NULL;


-- ==========================================
-- 3. LOGICAL OPERATORS (AND, OR, NOT, XOR)
-- ==========================================

-- AND (&&) : True if all conditions are met
SELECT * FROM demo_items WHERE quantity > 10 AND price < 100.00;

-- OR (||) : True if any condition is met
SELECT * FROM demo_items WHERE quantity > 40 OR price > 1000.00;

-- NOT (!) : Reverses the boolean result
SELECT * FROM demo_items WHERE NOT (category_code = 2);

-- XOR : True if one condition is true, but not both
SELECT * FROM demo_items WHERE quantity > 20 XOR price > 100.00;


-- ==========================================
-- 4. BITWISE OPERATORS (&, |, ^, <<, >>)
-- ==========================================
-- Evaluated using numeric values (e.g., 5 is binary 0101, 3 is binary 0011)
SELECT 
    5 & 3 AS bitwise_and,       -- Bitwise AND (0001 = 1)
    5 | 3 AS bitwise_or,        -- Bitwise OR  (0111 = 7)
    5 ^ 3 AS bitwise_xor,       -- Bitwise XOR (0110 = 6)
    5 << 1 AS bitwise_left_shift,  -- Left shift  (1010 = 10)
    5 >> 1 AS bitwise_right_shift; -- Right shift (0010 = 2)


-- ==========================================
-- 5. ASSIGNMENT OPERATORS (=, :=)
-- ==========================================
-- Using user-defined variables with assignment operators
SET @tax_rate := 0.08; -- Assignment using :=

SELECT 
    item_name,
    price,
    price * @tax_rate AS calculated_tax
FROM demo_items;