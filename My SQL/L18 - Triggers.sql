-- ==========================================
-- SETUP: Database and Tables
-- ==========================================
CREATE DATABASE IF NOT EXISTS trigger_demo_db;
USE trigger_demo_db;

DROP TABLE IF EXISTS employee_audit_logs;
DROP TABLE IF EXISTS employees;

-- Main Table
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

-- Audit Log Table to track changes
CREATE TABLE employee_audit_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    action_type VARCHAR(20),
    old_salary DECIMAL(10, 2),
    new_salary DECIMAL(10, 2),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- ==========================================
-- 1. BEFORE INSERT Trigger (Data Validation & Normalization)
-- ==========================================

DELIMITER //

CREATE TRIGGER before_employee_insert
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    -- Normalize department name to uppercase
    SET NEW.department = UPPER(NEW.department);
    
    -- Safeguard: Prevent negative salary values
    IF NEW.salary < 0 THEN
        SET NEW.salary = 0.00;
    END IF;
END //

DELIMITER ;

-- ==========================================
-- 2. AFTER INSERT Trigger (Audit Logging)
-- ==========================================

DELIMITER //

CREATE TRIGGER after_employee_insert
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_audit_logs (emp_id, action_type, new_salary)
    VALUES (NEW.emp_id, 'INSERT', NEW.salary);
END //

DELIMITER ;

-- ==========================================
-- TEST INSERT TRIGGERS
-- ==========================================
INSERT INTO employees (emp_name, department, salary) VALUES 
('Alice Smith', 'it', 95000.00),     -- 'it' will be auto-capitalized to 'IT'
('Bob Jones', 'hr', 55000.00);

-- Verify results
SELECT * FROM employees;
SELECT * FROM employee_audit_logs;

-- ==========================================
-- 3. AFTER UPDATE Trigger (Tracking Salary Changes)
-- ==========================================

DELIMITER //

CREATE TRIGGER after_employee_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    -- Check if the salary was modified
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO employee_audit_logs (emp_id, action_type, old_salary, new_salary)
        VALUES (NEW.emp_id, 'UPDATE_SALARY', OLD.salary, NEW.salary);
    END IF;
END //

DELIMITER ;

-- ==========================================
-- TEST UPDATE TRIGGER
-- ==========================================
-- Give Alice a raise
UPDATE employees 
SET salary = 105000.00 
WHERE emp_id = 1;

-- Verify audit logs captured the salary update
SELECT * FROM employee_audit_logs;

-- ==========================================
-- 4. BEFORE DELETE Trigger (Safeguard / Restriction)
-- ==========================================
DELIMITER //

CREATE TRIGGER before_employee_delete
BEFORE DELETE ON employees
FOR EACH ROW
BEGIN
    -- Check if employee status is locked
    IF OLD.status = 'LOCKED' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Deletion Blocked: Cannot delete an employee with a LOCKED status.';
    END IF;
END //

DELIMITER ;

-- ==========================================
-- TEST DELETE TRIGGER
-- ==========================================
-- Insert a locked employee
INSERT INTO employees (emp_name, department, salary, status) 
VALUES ('Charlie Guard', 'SECURITY', 60000.00, 'LOCKED');

-- FAILURE TEST (Uncomment to test trigger blocking):
-- DELETE FROM employees WHERE emp_name = 'Charlie Guard';

-- SUCCESS TEST: Delete an active employee (Allowed)
DELETE FROM employees WHERE emp_name = 'Bob Jones';
SELECT * FROM employees;

