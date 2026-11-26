-- ==========================================
-- SETUP: Database and Sample Tables
-- ==========================================
CREATE DATABASE IF NOT EXISTS view_demo_db;
USE view_demo_db;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary DECIMAL(10, 2),
    status VARCHAR(20),
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Insert sample departments
INSERT INTO departments (dept_id, dept_name) VALUES 
(1, 'IT'), 
(2, 'HR'), 
(3, 'Sales');

-- Insert sample employees
INSERT INTO employees (emp_id, emp_name, dept_id, salary, status) VALUES 
(101, 'Alice', 1, 95000.00, 'ACTIVE'),
(102, 'Bob', 1, 60000.00, 'ACTIVE'),
(103, 'Charlie', 2, 50000.00, 'ACTIVE'),
(104, 'Diana', 3, 80000.00, 'INACTIVE');


-- ==========================================
-- 1. CREATE A VIEW
-- ==========================================
-- Creates a virtual table that joins employees with departments 
-- and filters only active staff, hiding sensitive columns like salary.

CREATE VIEW active_employee_details AS
SELECT 
    e.emp_id,
    e.emp_name,
    d.dept_name,
    e.status
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.status = 'ACTIVE';


-- ==========================================
-- 2. QUERY THE VIEW
-- ==========================================
-- You interact with a view just like a regular table.
SELECT * FROM active_employee_details;

-- You can also apply filters and sorting on top of the view
SELECT * 
FROM active_employee_details 
WHERE dept_name = 'IT';


-- ==========================================
-- 3. MODIFY AN EXISTING VIEW (CREATE OR REPLACE)
-- ==========================================
-- If you need to change a view's query, use CREATE OR REPLACE 
-- instead of dropping and recreating it. Let's add the salary column back.

CREATE OR REPLACE VIEW active_employee_details AS
SELECT 
    e.emp_id,
    e.emp_name,
    d.dept_name,
    e.salary,
    e.status
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.status = 'ACTIVE';

-- Query the updated view
SELECT * FROM active_employee_details;


-- ==========================================
-- 4. VIEW WITH CHECK OPTION
-- ==========================================
-- The 'WITH CHECK OPTION' ensures that any INSERT or UPDATE statements 
-- executed through the view cannot violate the view's WHERE condition.

CREATE VIEW it_department_staff AS
SELECT emp_id, emp_name, dept_id, status
FROM employees
WHERE dept_id = 1
WITH CHECK OPTION;

-- SUCCESS: Inserting an IT employee (dept_id = 1) through the view works fine
INSERT INTO it_department_staff (emp_id, emp_name, dept_id, status) 
VALUES (105, 'Evan', 1, 'ACTIVE');

-- FAILURE TEST (Uncomment to see error):
-- MySQL will reject this because dept_id 3 violates the view's condition (dept_id = 1)
-- INSERT INTO it_department_staff (emp_id, emp_name, dept_id, status) 
-- VALUES (106, 'Frank', 3, 'ACTIVE');


-- ==========================================
-- 5. DROP A VIEW
-- ==========================================
-- Permanently removes the view definition (does not delete underlying table data).
DROP VIEW IF EXISTS active_employee_details;
DROP VIEW IF EXISTS it_department_staff;