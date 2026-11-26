USE CompanyDB;
GO

-- 0. Cleanup existing triggers and tables
IF OBJECT_ID('trg_Employees_AfterInsert', 'TR') IS NOT NULL DROP TRIGGER trg_Employees_AfterInsert;
IF OBJECT_ID('trg_Employees_AfterUpdate', 'TR') IS NOT NULL DROP TRIGGER trg_Employees_AfterUpdate;
IF OBJECT_ID('trg_Employees_InsteadOfDelete', 'TR') IS NOT NULL DROP TRIGGER trg_Employees_InsteadOfDelete;
IF OBJECT_ID('TriggerAuditLog', 'U') IS NOT NULL DROP TABLE TriggerAuditLog;
IF OBJECT_ID('TriggerEmployees', 'U') IS NOT NULL DROP TABLE TriggerEmployees;
GO

-- Create Main Table
CREATE TABLE TriggerEmployees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Create Audit Log Table
CREATE TABLE TriggerAuditLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    ActionType VARCHAR(20),
    EmpID INT,
    LogDetails VARCHAR(255),
    LogTimestamp DATETIME DEFAULT GETDATE()
);
GO

-- 1. Demonstration: AFTER INSERT Trigger
-- Create AFTER INSERT Trigger
CREATE TRIGGER trg_Employees_AfterInsert
ON TriggerEmployees
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    -- Automatically log every new employee insertion using the 'inserted' table
    INSERT INTO TriggerAuditLog (ActionType, EmpID, LogDetails)
    SELECT 
        'INSERT', 
        EmpID, 
        CONCAT('Added employee: ', EmpName, ' with starting salary: $', Salary)
    FROM inserted;
END;
GO

-- TEST: Insert a new record
INSERT INTO TriggerEmployees (EmpID, EmpName, Salary) VALUES (1, 'Alice Smith', 85000.00);
GO

-- Verify the audit log captured the insert automatically
SELECT * FROM TriggerAuditLog;
GO

-- 2. Demonstration: AFTER UPDATE Trigger
-- Create AFTER UPDATE Trigger
CREATE TRIGGER trg_Employees_AfterUpdate
ON TriggerEmployees
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Log salary changes by joining deleted and inserted tables
    INSERT INTO TriggerAuditLog (ActionType, EmpID, LogDetails)
    SELECT 
        'UPDATE', 
        i.EmpID, 
        CONCAT('Salary changed for ', i.EmpName, ' from $', d.Salary, ' to $', i.Salary)
    FROM deleted d
    JOIN inserted i ON d.EmpID = i.EmpID
    WHERE d.Salary <> i.Salary; -- Only log if salary actually changed
END;
GO

-- TEST: Update Alice's salary
UPDATE TriggerEmployees 
SET Salary = 92000.00 
WHERE EmpID = 1;
GO

-- Verify audit log captured the update details
SELECT * FROM TriggerAuditLog;
GO

-- 3. Demonstration: INSTEAD OF DELETE Trigger
-- Create INSTEAD OF DELETE Trigger
CREATE TRIGGER trg_Employees_InsteadOfDelete
ON TriggerEmployees
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- Log the blocked deletion attempt
    INSERT INTO TriggerAuditLog (ActionType, EmpID, LogDetails)
    SELECT 
        'DELETE_BLOCKED', 
        EmpID, 
        CONCAT('Blocked deletion attempt for employee: ', EmpName)
    FROM deleted;

    -- Raise an error and prevent the actual physical delete from occurring
    RAISERROR('Security Policy: Direct deletion of employee records is strictly prohibited.', 16, 1);
END;
GO

-- TEST: Attempt to delete Alice (This will be intercepted and blocked by the trigger)
DELETE FROM TriggerEmployees WHERE EmpID = 1;
GO

-- Verify the record still exists in the table despite the delete command
SELECT * FROM TriggerEmployees;
GO

-- Verify the audit log recorded the blocked attempt
SELECT * FROM TriggerAuditLog;
GO