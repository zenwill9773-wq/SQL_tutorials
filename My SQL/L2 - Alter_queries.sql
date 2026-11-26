-- ==========================================
-- SETUP: Create a baseline table for demonstration
-- ==========================================
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- Clean up if the table already exists
DROP TABLE IF EXISTS employees;

-- Create initial table
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT ,
    first_name VARCHAR(50) ,
    last_name VARCHAR(50) ,
    salary DECIMAL(10, 2)
);


-- ==========================================
-- 1. ADD COLUMN
-- ==========================================
-- Add a single new column 'email' with a unique constraint
ALTER TABLE employees 
ADD COLUMN email VARCHAR(100);

-- Add multiple columns at once (phone number and hire date)
ALTER TABLE employees 
ADD COLUMN phone_number VARCHAR(20),
ADD COLUMN hire_date DATE;


-- ==========================================
-- 2. DROP COLUMN
-- ==========================================
-- Remove a column that is no longer needed
ALTER TABLE employees 
DROP COLUMN phone_number;


-- ==========================================
-- 3. MODIFY COLUMN (Change type or constraints)
-- ==========================================
-- Change the data type / size of an existing column
ALTER TABLE employees 
MODIFY COLUMN first_name VARCHAR(75);


-- ==========================================
-- 4. CHANGE COLUMN (Rename column + change type)
-- ==========================================
-- Rename 'salary' to 'monthly_salary' and redefine its precision
ALTER TABLE employees 
CHANGE COLUMN salary monthly_salary DECIMAL(12, 2);


-- ==========================================
-- 5. RENAME TABLE
-- ==========================================
-- Rename the entire table to something new
ALTER TABLE employees 
RENAME TO staff_members;


-- ==========================================
-- 6. VERIFY THE FINAL STRUCTURE
-- ==========================================
-- Check the updated table schema
DESCRIBE staff_members;

-- View table contents
SELECT * FROM staff_members;