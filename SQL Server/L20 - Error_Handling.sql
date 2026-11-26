USE CompanyDB;
GO

-- 0. Setup: Create a test table
IF OBJECT_ID('ErrorLogDemo', 'U') IS NOT NULL DROP TABLE ErrorLogDemo;
GO

CREATE TABLE ErrorLogDemo (
    ID INT PRIMARY KEY,
    ItemName VARCHAR(50)
);

-- Insert a baseline record
INSERT INTO ErrorLogDemo (ID, ItemName) VALUES (1, 'Widget A');
GO

-- ==========================================
-- 1. DEMO: Catching a Runtime Error (PK Violation)
-- ==========================================
PRINT '=== SCENARIO 1: Primary Key Violation ===';

BEGIN TRY
    PRINT 'Attempting to insert a duplicate primary key...';
    
    -- This will fail because ID 1 already exists
    INSERT INTO ErrorLogDemo (ID, ItemName) VALUES (1, 'Duplicate Widget');
    
    PRINT 'This line will NOT execute because the error aborted the TRY block.';
END TRY
BEGIN CATCH
    PRINT '❌ Error occurred! Redirected to CATCH block.';
    
    -- Capture and display error metadata
    SELECT 
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_SEVERITY() AS ErrorSeverity,
        ERROR_STATE() AS ErrorState,
        ERROR_LINE() AS ErrorLine,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO


-- ==========================================
-- 2. DEMO: Raising and Catching Custom Errors (THROW)
-- ==========================================
PRINT '=== SCENARIO 2: Custom Business Rule Error using THROW ===';

BEGIN TRY
    DECLARE @OrderQty INT = -10;

    PRINT 'Checking inventory quantity...';
    
    -- Enforce a business rule
    IF @OrderQty < 0
    BEGIN
        -- THROW syntax: THROW error_number, 'message', state
        -- Custom error numbers must be between 50000 and 2147483647
        ;THROW 50001, 'Invalid quantity: Order quantity cannot be negative.', 1;
    END

    PRINT 'Order processed successfully.';
END TRY
BEGIN CATCH
    PRINT '❌ Custom exception caught!';
    
    SELECT 
        ERROR_NUMBER() AS CustomErrorNumber,
        ERROR_MESSAGE() AS CustomErrorMessage;
END CATCH;
GO