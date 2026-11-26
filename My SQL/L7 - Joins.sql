CREATE DATABASE IF NOT EXISTS join_demo_db;
USE join_demo_db;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- Parent Table
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Child Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT, -- Foreign key reference
    salary DECIMAL(10, 2)
);

-- Insert Departments (Notice 'Marketing' has no employees)
INSERT INTO departments (dept_id, dept_name) VALUES 
(1, 'Engineering'),
(2, 'HR'),
(3, 'Sales'),
(4, 'Marketing');

-- Insert Employees (Notice 'Diana' has NULL dept_id, meaning no department)
INSERT INTO employees (emp_id, emp_name, dept_id, salary) VALUES 
(101, 'Alice', 1, 85000.00),
(102, 'Bob', 1, 72000.00),
(103, 'Charlie', 2, 65000.00),
(104, 'Diana', NULL, 60000.00),
(105, 'Ethan', 3, 78000.00);

-- 1. INNER JOIN
-- Returns only employees who are assigned to a valid department 
-- (Excludes Diana because her dept_id is NULL, and excludes Marketing because no employee is in it)
SELECT employees.emp_name, departments.dept_name, employees.salary
FROM employees
INNER JOIN departments ON employees.dept_id = departments.dept_id;

-- 2. LEFT JOIN (or LEFT OUTER JOIN)
-- Returns ALL employees, even if they don't belong to a department (Diana will show NULL for dept_name)
SELECT employees.emp_name, departments.dept_name
FROM employees
LEFT JOIN departments ON employees.dept_id = departments.dept_id;

-- 3. RIGHT JOIN (or RIGHT OUTER JOIN)
-- Returns ALL departments, even if no employees work in them (Marketing will show NULL for emp_name)
SELECT employees.emp_name, departments.dept_name
FROM departments
RIGHT JOIN employees ON departments.dept_id = employees.dept_id;
-- Note: Table order in RIGHT JOIN determines which side is preserved as "all"

-- 4. FULL OUTER JOIN (Emulated in MySQL)
-- MySQL does not natively support the FULL OUTER JOIN keyword. However, you can achieve the exact same result by combining a LEFT JOIN and a RIGHT JOIN using UNION. It returns all rows from both tables, matching them where possible and filling missing sides with NULL.
-- Returns everything from both tables: unassigned employees AND empty departments
SELECT employees.emp_name, departments.dept_name
FROM employees
LEFT JOIN departments ON employees.dept_id = departments.dept_id

UNION

SELECT employees.emp_name, departments.dept_name
FROM employees
RIGHT JOIN departments ON employees.dept_id = departments.dept_id;

-- 5. CROSS JOIN
-- Generates every possible combination of employees and departments
SELECT employees.emp_name, departments.dept_name
FROM employees
CROSS JOIN departments;

-- 6. SELF JOIN
-- Setup a quick manager relationship for demonstration
ALTER TABLE employees ADD COLUMN manager_id INT;
UPDATE employees SET manager_id = 101 WHERE emp_id IN (102, 103, 104); -- Alice (101) manages Bob, Charlie, and Diana

-- Query to pair each employee with their respective manager's name
SELECT 
    e.emp_name AS Employee,
    m.emp_name AS Manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

