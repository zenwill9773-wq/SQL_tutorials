-- ==========================================
-- SETUP: Database and Sample Table
-- ==========================================
CREATE DATABASE IF NOT EXISTS function_demo_db;
USE function_demo_db;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE
);

-- Insert sample data (with lowercase names to demo string functions)
INSERT INTO employees (emp_name, department, salary, hire_date) VALUES 
('alice smith', 'IT', 95000.50, '2022-03-15'),
('bob jones', 'HR', 55000.20, '2023-07-01'),
('charlie brown', 'IT', 82000.75, '2021-01-10');

-- ==========================================
-- 1. Built-in String Functions
-- ==========================================

SELECT 
    emp_name,
    UPPER(emp_name) AS upper_name,                 -- Converts to uppercase
    CONCAT(emp_name, ' (', department, ')') AS profile_tag, -- Concatenates strings
    SUBSTRING(emp_name, 1, 5) AS first_five_chars, -- Extracts part of a string
    LENGTH(emp_name) AS name_length                -- Returns string byte length
FROM employees;

-- ==========================================
-- 2. Built-in Numeric and Mathematical Functions
-- ==========================================
SELECT 
    emp_name,
    salary,
    ROUND(salary, 0) AS rounded_salary,            -- Rounds to nearest integer
    CEIL(salary) AS ceiling_salary,                -- Rounds up to next integer
    FLOOR(salary) AS floor_salary,                 -- Rounds down to previous integer
    MOD(salary, 1000) AS remainder                 -- Modulus division remainder
FROM employees;

-- ==========================================
-- 3. Built-in Date and Time Functions
-- ==========================================
SELECT 
    emp_name,
    hire_date,
    YEAR(hire_date) AS hire_year,                  -- Extracts year
    DATE_ADD(hire_date, INTERVAL 1 YEAR) AS review_date, -- Adds time intervals
    DATEDIFF(CURRENT_DATE(), hire_date) AS days_employed -- Calculates day difference
FROM employees;

-- ==========================================
-- 4. Built-in Aggregate Functions
-- ==========================================
SELECT 
    COUNT(*) AS total_employees,
    SUM(salary) AS total_payroll,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- ==========================================
-- 5. User-Defined Stored Functions (CREATE FUNCTION)
-- ==========================================
-- Unlike stored procedures (which return multiple result sets via OUT parameters), a Stored Function computes and returns a single scalar value and can be used directly inside SQL expressions (SELECT, WHERE, etc.).
-- Allow function creation without explicit deterministic declarations if needed
SET GLOBAL log_bin_trust_function_creators = 1;

DROP FUNCTION IF EXISTS CalculateAnnualBonus;

DELIMITER //

-- Creates a function that calculates a custom bonus based on salary
CREATE FUNCTION CalculateAnnualBonus(p_salary DECIMAL(10, 2))
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    DECLARE v_bonus DECIMAL(10, 2);
    
    -- If salary is greater than 80,000 bonus is 10%, otherwise 5%
    IF p_salary > 80000.00 THEN
        SET v_bonus = p_salary * 0.10;
    ELSE
        SET v_bonus = p_salary * 0.05;
    END IF;
    
    RETURN v_bonus;
END //

DELIMITER ;

-- ==========================================
-- QUERY USING THE CUSTOM STORED FUNCTION
-- ==========================================
SELECT 
    emp_name,
    salary,
    CalculateAnnualBonus(salary) AS calculated_bonus
FROM employees;