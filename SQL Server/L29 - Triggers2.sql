-- Create Employee table
CREATE TABLE Employee
(
  Id int Primary Key,
  Name nvarchar(30),
  Salary int,
  Gender nvarchar(10),
  DepartmentId int
)
GO

-- Insert data into Employee table
INSERT INTO Employee VALUES (1,'Pranaya', 5000, 'Male', 3)
INSERT INTO Employee VALUES (2,'Priyanka', 5400, 'Female', 2)
INSERT INTO Employee VALUES (3,'Anurag', 6500, 'male', 1)
INSERT INTO Employee VALUES (4,'sambit', 4700, 'Male', 2)
INSERT INTO Employee VALUES (5,'Hina', 6600, 'Female', 3)


-- Create EmployeeAudit Table
CREATE TABLE EmployeeAudit
(
  ID INT IDENTITY(1,1) PRIMARY KEY,
  AuditData VARCHAR(MAX),
  AuditDate DATETIME
)
GO

USE CompanyDB;
GO

-- ==========================================
-- 1. MODIFY INSERT TRIGGER (Set-Based)
-- ==========================================
IF OBJECT_ID('tr_Employee_For_Insert', 'TR') IS NOT NULL
    DROP TRIGGER tr_Employee_For_Insert;
GO

CREATE TRIGGER tr_Employee_For_Insert
ON Employee
FOR INSERT
AS
BEGIN
    SET NOCOUNT ON; -- stops those row-count messages from being generated and sent back.

    -- Directly insert all inserted rows into the audit table at once
    INSERT INTO EmployeeAudit (AuditData, AuditDate)
    SELECT 
        CONCAT('New employee Added with ID = ', CAST(Id AS VARCHAR(10)), ' and Name = ', Name),
        GETDATE()
    FROM inserted;
END;
GO

-- ==========================================
-- 2. MODIFY DELETE TRIGGER (Set-Based)
-- ==========================================
IF OBJECT_ID('tr_Employee_For_Delete', 'TR') IS NOT NULL
    DROP TRIGGER tr_Employee_For_Delete;
GO

CREATE TRIGGER tr_Employee_For_Delete
ON Employee
FOR DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- Directly insert all deleted rows into the audit table at once
    INSERT INTO EmployeeAudit (AuditData, AuditDate)
    SELECT 
        CONCAT('An employee is deleted with ID = ', CAST(Id AS VARCHAR(10)), ' and Name = ', Name),
        GETDATE()
    FROM deleted;
END;
GO

-- Test Multi-Row Insert
INSERT INTO Employee VALUES 
(6, 'Saroj', 3300, 'Male', 2),
(7, 'Neha', 7200, 'Female', 1);
GO

-- Check Audit Log for Inserts
SELECT * FROM EmployeeAudit;
GO

-- Test Multi-Row Delete
DELETE FROM Employee WHERE ID IN (6, 7);
GO

-- Check Audit Log for Deletes
SELECT * FROM EmployeeAudit;
GO