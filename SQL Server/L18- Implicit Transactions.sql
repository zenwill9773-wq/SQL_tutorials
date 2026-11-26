USE CompanyDB;
GO

-- 0. Setup: Create a test table
IF OBJECT_ID('ImplicitDemo', 'U') IS NOT NULL DROP TABLE ImplicitDemo;
GO

CREATE TABLE ImplicitDemo (
    ID INT PRIMARY KEY,
    ItemName VARCHAR(50),
    Quantity INT
);

INSERT INTO ImplicitDemo VALUES (1, 'Widget A', 10);
GO

-- ==========================================
-- 1. ENABLE IMPLICIT TRANSACTIONS
-- ==========================================
SET IMPLICIT_TRANSACTIONS ON;
GO

-- Step 2: Perform an UPDATE. 
-- Notice we did NOT write "BEGIN TRANSACTION", but a transaction starts automatically!
UPDATE ImplicitDemo 
SET Quantity = 50 
WHERE ID = 1;

-- Check the transaction count (@@TRANCOUNT will be 1, proving a transaction is active)
SELECT @@TRANCOUNT AS ActiveTransactionCount;
GO

-- Step 3: Rollback the implicit transaction manually
ROLLBACK TRANSACTION;
GO

-- Verify data: Quantity remains 10 because the update was rolled back
SELECT * FROM ImplicitDemo;
GO

-- ==========================================
-- 2. DEMONSTRATING AN IMPLICIT COMMIT
-- ==========================================

-- Another DML statement automatically starts a new implicit transaction
UPDATE ImplicitDemo 
SET Quantity = 99 
WHERE ID = 1;

-- Verify transaction is active again
SELECT @@TRANCOUNT AS ActiveTransactionCountAfterUpdate;
GO

-- Explicitly COMMIT the implicit transaction to save changes permanently
COMMIT TRANSACTION;
GO

-- Check transaction count after commit (should be 0)
SELECT @@TRANCOUNT AS TransactionCountAfterCommit;
GO

-- Verify data: Quantity is now permanently updated to 99
SELECT * FROM ImplicitDemo;
GO

-- ==========================================
-- 3. RESET TO DEFAULT AUTOCOMMIT MODE
-- ==========================================
SET IMPLICIT_TRANSACTIONS OFF;
GO