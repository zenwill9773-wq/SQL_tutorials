-- ==========================================
-- SETUP: Database and Sample Tables
-- ==========================================
CREATE DATABASE IF NOT EXISTS insert_select_demo_db;
USE insert_select_demo_db;

DROP TABLE IF EXISTS archived_employees;
DROP TABLE IF EXISTS active_employees;

-- 1. Source Table: Active Employees
CREATE TABLE active_employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    status VARCHAR(20)
);

-- 2. Target Table: Archived Employees (Must already exist)
CREATE TABLE archived_employees (
    archive_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    archived_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data into the source table
INSERT INTO active_employees (emp_id, emp_name, department, salary, status) VALUES 
(1, 'Alice', 'IT', 95000.00, 'ACTIVE'),
(2, 'Bob', 'HR', 45000.00, 'INACTIVE'),
(3, 'Charlie', 'Sales', 72000.00, 'ACTIVE'),
(4, 'Diana', 'IT', 60000.00, 'INACTIVE'),
(5, 'Ethan', 'HR', 52000.00, 'ACTIVE');


-- ==========================================
-- 1. BASIC INSERT INTO ... SELECT WITH A WHERE CLAUSE
-- ==========================================
-- Copies only inactive employees from the source table into the archive table.
-- Notice we specify columns in the target table matching the SELECT columns order.

INSERT INTO archived_employees (emp_id, emp_name, department, salary)
SELECT emp_id, emp_name, department, salary
FROM active_employees
WHERE status = 'INACTIVE';

-- Verify the target table contents
SELECT * FROM archived_employees;


-- ==========================================
-- 2. INSERT INTO ... SELECT WITH AGGREGATIONS / GROUP BY
-- ==========================================
-- Create a summary table to store department-wise salary totals

DROP TABLE IF EXISTS department_budgets;

CREATE TABLE department_budgets (
    dept_name VARCHAR(50) PRIMARY KEY,
    total_salary_expense DECIMAL(12, 2),
    employee_count INT
);

-- Populate summary table using an aggregate SELECT query from the source table
INSERT INTO department_budgets (dept_name, total_salary_expense, employee_count)
SELECT 
    department, 
    SUM(salary), 
    COUNT(*)
FROM active_employees
GROUP BY department;

-- Verify the summary results
SELECT * FROM department_budgets;