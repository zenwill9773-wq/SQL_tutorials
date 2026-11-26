-- ==========================================
-- SETUP: Database and Sample Table
-- ==========================================
CREATE DATABASE IF NOT EXISTS procedure_demo_db;
USE procedure_demo_db;

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

-- Insert sample data
INSERT INTO employees (emp_name, department, salary) VALUES 
('Alice', 'IT', 95000.00),
('Bob', 'HR', 55000.00),
('Charlie', 'IT', 82000.00),
('Diana', 'Sales', 70000.00),
('Ethan', 'HR', 48000.00);

-- ==========================================
-- 1. Basic Stored Procedure (No Parameters)
-- ==========================================
-- Change delimiter so MySQL doesn't treat internal semicolons as end-of-statement
DELIMITER //

CREATE PROCEDURE GetAllEmployees()
BEGIN
    SELECT * FROM employees;
END //

-- Reset delimiter back to standard semicolon
DELIMITER ;

-- EXECUTE THE PROCEDURE
CALL GetAllEmployees();

-- ==========================================
-- 2. Stored Procedure with an IN Parameter
-- ==========================================
DELIMITER //

CREATE PROCEDURE GetEmployeesByDept(IN p_dept_name VARCHAR(50))
BEGIN
    SELECT emp_id, emp_name, salary
    FROM employees
    WHERE department = p_dept_name;
END //

DELIMITER ;

-- EXECUTE THE PROCEDURE
CALL GetEmployeesByDept('IT');
CALL GetEmployeesByDept('HR');

-- ==========================================
-- 3. Stored Procedure with IN and OUT Parameters
-- ==========================================
DELIMITER //

CREATE PROCEDURE GetDepartmentEmployeeCount(
    IN p_dept_name VARCHAR(50),
    OUT p_emp_count INT
)
BEGIN
    -- Count employees in the specified department and assign to OUT variable
    SELECT COUNT(*) 
    INTO p_emp_count 
    FROM employees 
    WHERE department = p_dept_name;
END //

DELIMITER ;

-- EXECUTE THE PROCEDURE AND FETCH OUT VARIABLE
-- Call the procedure passing the department and a session variable (@total)
CALL GetDepartmentEmployeeCount('IT', @total);

-- Retrieve the value stored in the output variable
SELECT @total AS it_employee_count;

-- ==========================================
-- 4. Stored Procedure with an INOUT Parameter
-- ==========================================
DELIMITER //

CREATE PROCEDURE ApplyBonus(
    INOUT p_salary DECIMAL(10, 2),
    IN p_bonus_percentage DECIMAL(5, 2)
)
BEGIN
    -- Calculate new salary by adding the percentage bonus
    SET p_salary = p_salary + (p_salary * (p_bonus_percentage / 100));
END //

DELIMITER ;

-- EXECUTE THE PROCEDURE WITH AN INOUT VARIABLE
-- Initialize session variable
SET @current_salary = 50000.00;

-- Pass it into the procedure (10% bonus)
CALL ApplyBonus(@current_salary, 10.00);

-- View the modified value returned by the procedure
SELECT @current_salary AS updated_salary_with_bonus;

-- ==========================================
-- 5. Managing and Deleting Stored Procedures
-- ==========================================
-- Safely drop a procedure if it exists before recreating it
DROP PROCEDURE IF EXISTS GetAllEmployees;

-- DELIMITER //: Essential when writing multi-line procedures so MySQL parses the entire block together.