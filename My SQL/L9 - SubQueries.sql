-- ==========================================
-- SETUP: Database and Sample Data
-- ==========================================
CREATE DATABASE IF NOT EXISTS subquery_demo_db;
USE subquery_demo_db;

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
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Insert departments
INSERT INTO departments (dept_id, dept_name) VALUES 
(1, 'IT'), 
(2, 'HR'), 
(3, 'Sales');

-- Insert employees
INSERT INTO employees (emp_id, emp_name, dept_id, salary) VALUES 
(101, 'Alice', 1, 95000.00),
(102, 'Bob', 1, 60000.00),
(103, 'Charlie', 2, 50000.00),
(104, 'Diana', 2, 52000.00),
(105, 'Ethan', 3, 80000.00),
(106, 'Fay', 3, 45000.00);


-- ==========================================
-- 1. SCALAR SUBQUERY (Returns a Single Value)
-- ==========================================
-- Finds employees who earn more than the overall average salary of the entire company.

SELECT emp_name, salary 
FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees);


-- ==========================================
-- 2. MULTI-ROW SUBQUERY WITH 'IN' (Returns a List of Values)
-- ==========================================
-- Finds employees who work in departments named 'IT' or 'Sales'.

SELECT emp_name, salary, dept_id
FROM employees 
WHERE dept_id IN (
    SELECT dept_id 
    FROM departments 
    WHERE dept_name IN ('IT', 'Sales')
);


-- ==========================================
-- 3. CORRELATED SUBQUERY
-- ==========================================
-- A subquery that depends on the outer query. It evaluates row-by-row.
-- Finds employees who earn MORE than the average salary of *their specific department*.

SELECT e1.emp_name, e1.salary, e1.dept_id
FROM employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary) 
    FROM employees e2 
    WHERE e2.dept_id = e1.dept_id
);


-- ==========================================
-- 4. SUBQUERY IN THE FROM CLAUSE (Derived Table / Inline View)
-- ==========================================
-- Treats the result of a subquery as a temporary table that you can query against.
-- Finds departments where the average salary is greater than $60,000.

SELECT dept_avg.dept_id, dept_avg.avg_salary
FROM (
    SELECT dept_id, AVG(salary) AS avg_salary 
    FROM employees 
    GROUP BY dept_id
) AS dept_avg
WHERE dept_avg.avg_salary > 60000.00;


-- ==========================================
-- 5. EXISTS / NOT EXISTS SUBQUERY
-- ==========================================
-- Checks for the existence of rows (returns TRUE or FALSE, extremely efficient for large datasets).
-- Finds departments that have at least one employee earning over $90,000.

SELECT dept_name 
FROM departments d
WHERE EXISTS (
    SELECT 1 
    FROM employees e 
    WHERE e.dept_id = d.dept_id AND e.salary > 90000.00
);