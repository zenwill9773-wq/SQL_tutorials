-- ==========================================
-- SETUP: Database and Sample Bank Accounts Table
-- ==========================================
CREATE DATABASE IF NOT EXISTS transaction_demo_db;
USE transaction_demo_db;

DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    holder_name VARCHAR(50),
    balance DECIMAL(10, 2) CHECK (balance >= 0) -- Constraint ensures no negative balance
);

-- Insert initial balances
INSERT INTO accounts (account_id, holder_name, balance) VALUES 
(1, 'Alice', 1000.00),
(2, 'Bob', 500.00);

-- ==========================================
-- 1. Basic Transaction: SUCCESS (START TRANSACTION & COMMIT)
-- ==========================================

-- Start the transaction block
START TRANSACTION;

-- Step 1: Deduct from Alice

UPDATE accounts 
SET balance = balance - 200.00 
WHERE account_id = 1;

-- Step 2: Add to Bob
UPDATE accounts 
SET balance = balance + 200.00 
WHERE account_id = 2;

-- If everything looks good, save changes permanently
COMMIT;

-- Verify updated balances (Alice: 800, Bob: 700)
SELECT * FROM accounts;

-- ==========================================
-- 2. Basic Transaction: ROLLBACK ON FAILURE
-- ==========================================

START TRANSACTION;

-- Alice attempts to send an invalid amount or an error occurs
UPDATE accounts 
SET balance = balance - 500.00 
WHERE account_id = 1;

-- Simulate an unexpected error or interruption, or a manual decision to abort
ROLLBACK;

-- Verify balances remain unchanged because of the ROLLBACK
SELECT * FROM accounts;

-- ==========================================
-- 3. Using SAVEPOINT and ROLLBACK TO SAVEPOINT
-- ==========================================

START TRANSACTION;

-- Deduct $100 from Alice
UPDATE accounts SET balance = balance - 100.00 WHERE account_id = 1;

-- Set a savepoint here
SAVEPOINT after_first_transfer;

-- Deduct another $300 from Alice (say, for a fee or second transfer)
UPDATE accounts SET balance = balance - 300.00 WHERE account_id = 1;

-- Oops! We realize the second transfer was a mistake, but we want to keep the first $100 deduction.
ROLLBACK TO SAVEPOINT after_first_transfer;

-- Commit the remaining valid state (only the first $100 deduction stays)
COMMIT;

SELECT * FROM accounts;

-- ==========================================
-- 4. Advanced: Transaction with Automated Error Handling (Stored Procedure)
-- ==========================================

-- Drop procedure if it already exists
DROP PROCEDURE IF EXISTS TransferFunds;

DELIMITER //

CREATE PROCEDURE TransferFunds(
    IN p_sender_id INT,
    IN p_receiver_id INT,
    IN p_amount DECIMAL(10, 2)
)
BEGIN
    -- Declare an error handler: If ANY SQL exception occurs, rollback and exit
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        -- Rollback changes if an error occurs
        ROLLBACK;
        SELECT 'Transaction Failed! Database rolled back safely.' AS status_message;
    END;

    -- Start the transaction
    START TRANSACTION;

    -- Deduct from sender
    UPDATE accounts 
    SET balance = balance - p_amount 
    WHERE account_id = p_sender_id;

    -- Add to receiver
    UPDATE accounts 
    SET balance = balance + p_amount 
    WHERE account_id = p_receiver_id;

    -- If we reach this point without errors, commit the transaction
    COMMIT;
    SELECT 'Transaction Completed Successfully!' AS status_message;
END //

DELIMITER ;

-- ==========================================
-- TEST THE STORED PROCEDURE
-- ==========================================

-- Test 1: Successful transfer of $50 from Bob (2) to Alice (1)
CALL TransferFunds(2, 1, 50.00);

-- Test 2: Failing transfer where Alice tries to send $50,000 (violates balance >= 0 check constraint or triggers exception)
CALL TransferFunds(1, 2, 50000.00);

-- Check final account states
SELECT * FROM accounts;