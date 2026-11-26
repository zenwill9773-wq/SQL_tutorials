-- ==========================================
-- SETUP: Database and Test Table
-- ==========================================
CREATE DATABASE IF NOT EXISTS error_handling_db;
USE error_handling_db;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL
);

-- Insert a baseline record
INSERT INTO users (user_id, username) VALUES (1, 'alice_admin');

-- ==========================================
-- 1. Catching Specific Errors with an EXIT Handler
-- ==========================================

DROP PROCEDURE IF EXISTS SafeInsertUser;

DELIMITER //

CREATE PROCEDURE SafeInsertUser(
    IN p_id INT, 
    IN p_username VARCHAR(50), 
    OUT p_result_message VARCHAR(255)
)
BEGIN
    -- Declare an EXIT handler for MySQL Error 1062 (Duplicate entry)
    DECLARE EXIT HANDLER FOR 1062 
    BEGIN
        SET p_result_message = CONCAT('Failed: User ID ', p_id, ' or username already exists.');
    end;

    -- Attempt insertion
    INSERT INTO users (user_id, username) VALUES (p_id, p_username);
    
    -- If successful, this line executes
    SET p_result_message = 'Success: New user added successfully!';
END //

DELIMITER ;

-- ==========================================
-- TEST THE EXIT HANDLER
-- ==========================================

-- Test 1: Successful insertion
CALL SafeInsertUser(2, 'bob_builder', @msg);
SELECT @msg AS result;

-- Test 2: Triggering the error handler (Trying to insert duplicate ID 1)
CALL SafeInsertUser(1, 'charlie_clone', @msg);
SELECT @msg AS result;

-- ==========================================
-- 2. Using CONTINUE Handler for Batch Error Logging
-- ==========================================

DROP TABLE IF EXISTS error_logs;
DROP PROCEDURE IF EXISTS BatchProcessDemo;

-- Create an error log table
CREATE TABLE error_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    error_message VARCHAR(255),
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE PROCEDURE BatchProcessDemo()
BEGIN
    -- Declare a CONTINUE handler for any SQL exception
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION 
    BEGIN
        -- Log that an error occurred, but let the procedure keep running
        INSERT INTO error_logs (error_message) VALUES ('An error occurred during batch processing.');
    END;

    -- Step 1: Valid insert
    INSERT INTO users (user_id, username) VALUES (3, 'david_dev');

    -- Step 2: Intentional failure (Duplicate of user_id 3)
    INSERT INTO users (user_id, username) VALUES (3, 'david_duplicate');

    -- Step 3: Another valid insert (runs successfully despite Step 2 failing)
    INSERT INTO users (user_id, username) VALUES (4, 'emma_engineer');
    
    SELECT 'Batch processing finished execution.' AS status_report;
END //

DELIMITER ;

-- ==========================================
-- TEST THE CONTINUE HANDLER
-- ==========================================
CALL BatchProcessDemo();

-- Check users table (David and Emma were added; duplicate David failed silently)
SELECT * FROM users;

-- Check error logs (Captured the failure)
SELECT * FROM error_logs;

-- ==========================================
-- 3. Manually Raising Custom Errors using SIGNAL
-- ==========================================

DROP PROCEDURE IF EXISTS TransferBalance;

DELIMITER //

CREATE PROCEDURE TransferBalance(
    IN p_amount DECIMAL(10, 2)
)
BEGIN
    -- Business rule: Amount cannot be negative or zero
    IF p_amount <= 0.00 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Validation Error: Transfer amount must be greater than zero.';
    ELSE
        SELECT CONCAT('Successfully processed transfer of $', p_amount) AS transaction_status;
    END IF;
END //

DELIMITER ;

-- ==========================================
-- TEST THE SIGNAL ERROR
-- ==========================================

-- Test 1: Valid amount
CALL TransferBalance(150.00);

-- Test 2: Invalid amount (Will throw a custom runtime error with SQLSTATE '45000')
CALL TransferBalance(-50.00);