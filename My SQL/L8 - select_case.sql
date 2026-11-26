-- ==========================================
-- SETUP: Database and Sample Data
-- ==========================================
CREATE DATABASE IF NOT EXISTS case_demo_db;
USE case_demo_db;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    performance_score INT -- Scale of 1 to 5
);

-- Insert sample data
INSERT INTO employees (emp_name, department, salary, performance_score) VALUES
('Alice', 'IT', 95000.00, 5),
('Bob', 'HR', 45000.00, 3),
('Charlie', 'Sales', 72000.00, 4),
('Diana', 'IT', 60000.00, 2),
('Ethan', 'HR', 52000.00, 3),
('Fay', 'Sales', 85000.00, 5);


-- ==========================================
-- 1. SIMPLE CASE STATEMENT
-- ==========================================
-- Compares a single column or expression against exact values.
-- Useful for mapping codes or short names to readable labels.

SELECT 
    emp_name,
    department,
    CASE department
        WHEN 'IT' THEN 'Technology & Engineering'
        WHEN 'HR' THEN 'Human Resources'
        WHEN 'Sales' THEN 'Commercial & Revenue'
        ELSE 'General Operations' -- Default if no match is found
    END AS full_department_name
FROM employees;


-- ==========================================
-- 2. SEARCHED CASE STATEMENT
-- ==========================================
-- Evaluates distinct logical conditions (supports >, <, AND, OR, etc.).
-- Ideal for creating dynamic categories, brackets, or tiers.

SELECT 
    emp_name,
    salary,
    CASE 
        WHEN salary >= 85000 THEN 'Tier 1 (Senior)'
        WHEN salary >= 55000 THEN 'Tier 2 (Mid-Level)'
        ELSE 'Tier 3 (Junior)'
    END AS salary_tier
FROM employees;


-- ==========================================
-- 3. CASE WITH MULTIPLE CONDITIONS (AND / OR)
-- ==========================================
-- Combining complex rules to calculate bonuses or status.

SELECT 
    emp_name,
    salary,
    performance_score,
    CASE 
        WHEN salary < 60000 AND performance_score >= 4 THEN 'High Potential (Eligible for Promotion)'
        WHEN salary >= 80000 THEN 'Top Earner'
        ELSE 'Standard Review'
    END AS employee_review_status
FROM employees;


-- ==========================================
-- 4. CASE INSIDE AGGREGATE FUNCTIONS (Conditional Aggregation)
-- ==========================================
-- Extremely powerful trick: counts or sums specific subsets without needing multiple queries.

SELECT 
    department,
    COUNT(*) AS total_employees,
    -- Count only employees with high performance (score >= 4)
    SUM(CASE WHEN performance_score >= 4 THEN 1 ELSE 0 END) AS high_performers,
    -- Calculate average salary only for IT and Sales
    AVG(CASE WHEN department IN ('IT', 'Sales') THEN salary ELSE NULL END) AS target_dept_avg_salary
FROM employees
GROUP BY department;


-- ==========================================
-- 5. CASE INSIDE ORDER BY (Custom Sorting)
-- ==========================================
-- Forces custom non-alphabetical sorting orders.

SELECT emp_name, department
FROM employees
ORDER BY 
    CASE department
        WHEN 'IT' THEN 1
        WHEN 'Sales' THEN 2
        WHEN 'HR' THEN 3
        ELSE 4
    END, 
    emp_name ASC;