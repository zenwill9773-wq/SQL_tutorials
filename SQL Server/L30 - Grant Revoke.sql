USE CompanyDB;
GO

-- ==========================================
-- 0. SETUP: Create a test table and mock user
-- ==========================================
IF OBJECT_ID('DCL_TestTable', 'U') IS NOT NULL DROP TABLE DCL_TestTable;
GO

CREATE TABLE DCL_TestTable (
    ItemID INT PRIMARY KEY,
    ItemName VARCHAR(50),
    Price DECIMAL(10,2)
);

INSERT INTO DCL_TestTable VALUES (1, 'Laptop', 1200.00), (2, 'Mouse', 25.00);
GO

-- Create a server-level login (if it doesn't already exist)
IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'JuniorAnalystLogin')
BEGIN
    CREATE LOGIN JuniorAnalystLogin WITH PASSWORD = 'SecurePassword123!';
END
GO

-- Create a database-level user mapped to that login
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'JuniorAnalyst')
BEGIN
    CREATE USER JuniorAnalyst FOR LOGIN JuniorAnalystLogin;
END
GO

-- 1. The GRANT Command
-- Grant SELECT and INSERT permissions on our test table to the JuniorAnalyst user
GRANT SELECT, INSERT ON DCL_TestTable TO JuniorAnalyst;
PRINT 'Permissions GRANTED: JuniorAnalyst can now SELECT and INSERT.';
GO

-- TEST PERMISSION: Switch execution context to JuniorAnalyst to test access
EXECUTE AS USER = 'JuniorAnalyst';
GO

-- This SELECT will SUCCEED because SELECT was granted
SELECT * FROM DCL_TestTable;
GO

-- Revert back to original admin user
REVERT;
GO

-- 2. The REVOKE Command
-- Revoke the INSERT permission from JuniorAnalyst
REVOKE INSERT ON DCL_TestTable FROM JuniorAnalyst;
PRINT 'Permission REVOKED: JuniorAnalyst can no longer INSERT.';
GO

-- TEST PERMISSION: Switch context to test
EXECUTE AS USER = 'JuniorAnalyst';
GO

-- This INSERT will now FAIL with a permission error:
-- INSERT INTO DCL_TestTable VALUES (3, 'Keyboard', 45.00);

REVERT;
GO

-- 3. The DENY Command
-- Explicitly DENY SELECT access to JuniorAnalyst
DENY SELECT ON DCL_TestTable TO JuniorAnalyst;
PRINT 'Permission DENIED: JuniorAnalyst is explicitly blocked from SELECTing.';
GO

-- TEST PERMISSION: Switch context to test
EXECUTE AS USER = 'JuniorAnalyst';
GO

-- This SELECT will now FAIL, even if they were part of a role that had GRANT access, 
-- because DENY takes absolute precedence.
SELECT * FROM DCL_TestTable; 
GO

REVERT;
GO

-- 4. Cleanup DCL Test Objects
-- Drop user from database
DROP USER JuniorAnalyst;
GO

-- Drop login from server
DROP LOGIN JuniorAnalystLogin;
GO

-- Drop test table
DROP TABLE DCL_TestTable;
GO