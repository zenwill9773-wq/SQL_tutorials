USE CompanyDB;
GO

-- 0. Setup: Create a BankAccounts table with a Check constraint
IF OBJECT_ID('BankAccounts', 'U') IS NOT NULL DROP TABLE BankAccounts;
GO

CREATE TABLE BankAccounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(50),
    Balance DECIMAL(10,2) CHECK (Balance >= 0) -- Balance cannot drop below zero
);
GO

-- Insert initial balances
INSERT INTO BankAccounts (AccountID, AccountHolder, Balance) VALUES 
(1, 'Alice', 1000.00),
(2, 'Bob', 500.00);
GO

-- 1. Successful Transaction (COMMIT)
-- Scenario: Transfer $200 from Alice (Account 1) to Bob (Account 2)
BEGIN TRANSACTION;

-- Step 1: Deduct money from Alice
UPDATE BankAccounts 
SET Balance = Balance - 200.00 
WHERE AccountID = 1;

-- Step 2: Add money to Bob
UPDATE BankAccounts 
SET Balance = Balance + 200.00 
WHERE AccountID = 2;

-- If no errors occurred, commit the changes
COMMIT TRANSACTION;
PRINT 'Transaction committed successfully!';
GO

-- Verify updated balances (Alice: 800, Bob: 700)
SELECT * FROM BankAccounts;
GO

-- 2. Failed Transaction with Manual ROLLBACK
BEGIN TRANSACTION;

-- Step 1: Deduct $5000 from Alice (This would make Alice's balance negative)
UPDATE BankAccounts 
SET Balance = Balance - 5000.00 
WHERE AccountID = 1;

-- Simulating an error or a business rule failure
-- (In real scripts, you would check @@ERROR or catch exceptions)
PRINT 'An error occurred! Rolling back transaction...';

-- Undo all changes made since BEGIN TRANSACTION
ROLLBACK TRANSACTION;
GO

-- Verify balances remain unchanged due to the rollback
SELECT * FROM BankAccounts;
GO

-- 3. Best Practice: Using TRY...CATCH for Automated Rollbacks
BEGIN TRY
    BEGIN TRANSACTION;

    -- Attempt a valid transfer of $100
    UPDATE BankAccounts 
    SET Balance = Balance - 100.00 
    WHERE AccountID = 1;

    UPDATE BankAccounts 
    SET Balance = Balance + 100.00 
    WHERE AccountID = 2;

    -- If successful, commit
    COMMIT TRANSACTION;
    PRINT 'Money transfer completed successfully.';

END TRY
BEGIN CATCH
    -- Check if an active transaction exists before rolling back
    IF @@TRANCOUNT > 0
    BEGIN
        ROLLBACK TRANSACTION;
        PRINT 'Transaction failed and was rolled back.';
    END

    -- Display error details
    SELECT 
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO

-- Final check of table data
SELECT * FROM BankAccounts;
GO