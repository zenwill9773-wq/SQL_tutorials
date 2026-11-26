-- ==========================================
-- SETUP: Create a dedicated database
-- ==========================================
CREATE DATABASE IF NOT EXISTS constraint_demo_db;
USE constraint_demo_db;

-- Clean up previous runs
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;


-- ==========================================
-- 1. NOT NULL CONSTRAINT
-- ==========================================
-- Ensures that a column cannot store a NULL (missing) value. 
-- Every row must provide a value for this column.

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,       -- Cannot be left blank/NULL
    email VARCHAR(100) NOT NULL          -- Cannot be left blank/NULL
);

-- SUCCESS: Inserting valid data with required fields
INSERT INTO users (user_id, username, email) 
VALUES (1, 'john_doe', 'john@email.com');

-- FAILURE TEST (Uncomment to see error): 
-- MySQL will reject this because 'username' is missing (NULL).
-- INSERT INTO users (user_id, username, email) VALUES (2, NULL, 'test@email.com');


-- ==========================================
-- 2. UNIQUE CONSTRAINT
-- ==========================================
-- Ensures that all values in a column are distinct (no duplicate values allowed).

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_code VARCHAR(20) UNIQUE,         -- No two employees can have the same code
    full_name VARCHAR(50) NOT NULL
);

-- SUCCESS: Inserting unique employee codes
INSERT INTO employees (emp_id, emp_code, full_name) VALUES 
(101, 'EMP001', 'Alice Smith'),
(102, 'EMP002', 'Bob Jones');

-- FAILURE TEST (Uncomment to see error):
-- MySQL will reject this because 'EMP001' already exists in the table.
-- INSERT INTO employees (emp_id, emp_code, full_name) VALUES (103, 'EMP001', 'Charlie Brown');


-- ==========================================
-- 3. PRIMARY KEY CONSTRAINT
-- ==========================================
-- Uniquely identifies each record in a table. 
-- A primary key combines BOTH 'NOT NULL' and 'UNIQUE' automatically. 
-- A table can only have one primary key (which can consist of single or multiple columns).

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,             -- Uniquely identifies each department and cannot be NULL
    dept_name VARCHAR(50) NOT NULL
);

INSERT INTO departments (dept_id, dept_name) VALUES 
(1, 'Engineering'),
(2, 'Human Resources');

-- FAILURE TEST (Uncomment to see errors):
-- Error 1: Duplicate primary key (dept_id 1 already exists)
-- INSERT INTO departments (dept_id, dept_name) VALUES (1, 'Marketing');

-- Error 2: NULL value in primary key
-- INSERT INTO departments (dept_id, dept_name) VALUES (NULL, 'Sales');


-- ==========================================
-- 4. FOREIGN KEY CONSTRAINT
-- ==========================================
-- Used to link two tables together and enforce referential integrity. 
-- It ensures that the value in the child table's column must match an existing value 
-- in the parent table's primary key column.

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50) NOT NULL,
    dept_id INT,                         -- Foreign key column referencing departments(dept_id)
    CONSTRAINT fk_department
        FOREIGN KEY (dept_id) 
        REFERENCES departments(dept_id)
        ON DELETE CASCADE                -- If parent dept is deleted, delete its projects too
        ON UPDATE CASCADE                -- If parent dept_id changes, update here too
);

-- SUCCESS: Inserting project with a valid dept_id (1 exists in departments)
INSERT INTO projects (project_id, project_name, dept_id) 
VALUES (501, 'Cloud Migration', 1);

-- FAILURE TEST (Uncomment to see error):
-- MySQL will reject this because dept_id 99 does not exist in the departments table.
-- INSERT INTO projects (project_id, project_name, dept_id) VALUES (502, 'AI Research', 99);


-- ==========================================
-- 5. CHECK CONSTRAINT
-- ==========================================
-- Ensures that all values in a column satisfy a specific boolean condition/expression.
-- (Fully supported in MySQL 8.0.16 and later).

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    holder_name VARCHAR(50) NOT NULL,
    balance DECIMAL(10, 2) CHECK (balance >= 0.00), -- Balance can never be negative
    age INT CHECK (age >= 18)                       -- Account holder must be an adult
);

-- SUCCESS: Inserting valid balance and age
INSERT INTO accounts (account_id, holder_name, balance, age) 
VALUES (1, 'David Miller', 1500.00, 25);

-- FAILURE TEST (Uncomment to see error):
-- MySQL will reject this because age 16 violates the CHECK (age >= 18) constraint.
-- INSERT INTO accounts (account_id, holder_name, balance, age) VALUES (2, 'Young Kid', 500.00, 16);


-- ==========================================
-- 6. DEFAULT CONSTRAINT
-- ==========================================
-- Provides a default value for a column when no explicit value is specified during an insert.

CREATE TABLE subscriptions (
    sub_id INT PRIMARY KEY,
    user_name VARCHAR(50) NOT NULL,
    plan_type VARCHAR(20) DEFAULT 'STANDARD',     -- Defaults to 'STANDARD' if omitted
    status VARCHAR(20) DEFAULT 'ACTIVE',          -- Defaults to 'ACTIVE' if omitted
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Defaults to current system time
);

-- SUCCESS: Inserting without specifying plan_type, status, or joined_date
INSERT INTO subscriptions (sub_id, user_name) 
VALUES (1, 'Emma Watson');

-- Verify that default values were populated automatically
SELECT * FROM subscriptions;


-- ==========================================
-- 7. AUTO_INCREMENT CONSTRAINT
-- ==========================================
-- Automatically generates a unique sequential integer (1, 2, 3, ...) 
-- whenever a new row is inserted. Typically used on primary key columns.

CREATE TABLE logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,       -- Auto-generates ID numbers
    log_message VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- SUCCESS: Inserting records without providing log_id
INSERT INTO logs (log_message) VALUES ('System boot complete');
INSERT INTO logs (log_message) VALUES ('User logged in successfully');
INSERT INTO logs (log_message) VALUES ('Database backup initiated');

-- View auto-incremented results
SELECT * FROM logs;