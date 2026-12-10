USE CompanyDB;
GO

-- Cleanup existing objects
IF OBJECT_ID('View_EmpDetails', 'V') IS NOT NULL DROP VIEW View_EmpDetails;
IF OBJECT_ID('View_ITStaff', 'V') IS NOT NULL DROP VIEW View_ITStaff;
IF OBJECT_ID('View_SchemaBound', 'V') IS NOT NULL DROP VIEW View_SchemaBound;
IF OBJECT_ID('View_Encrypted', 'V') IS NOT NULL DROP VIEW View_Encrypted;
IF OBJECT_ID('ViewEmployeesBase', 'U') IS NOT NULL DROP TABLE ViewEmployeesBase;
IF OBJECT_ID('ViewDeptBase', 'U') IS NOT NULL DROP TABLE ViewDeptBase;
GO

-- Create Parent Table
CREATE TABLE ViewDeptBase (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- Create Child Table
CREATE TABLE ViewEmployeesBase (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50) NOT NULL,
    DeptID INT,
    Salary DECIMAL(10,2),
    Email VARCHAR(100)
);
GO

-- Insert sample data
INSERT INTO ViewDeptBase (DeptID, DeptName) VALUES (1, 'IT'), (2, 'HR'), (3, 'Finance');

INSERT INTO ViewEmployeesBase (EmpID, EmpName, DeptID, Salary, Email) VALUES 
(101, 'Alice Smith', 1, 95000.00, 'alice@company.com'),
(102, 'Bob Jones', 2, 55000.00, 'bob@company.com'),
(103, 'Charlie Brown', 1, 90000.00, 'charlie@company.com');
GO

-- 1. Creating and Querying a Basic View
-- Create a view that joins Employees and Departments
CREATE VIEW View_EmpDetails AS
SELECT 
    e.EmpID, 
    e.EmpName, 
    d.DeptName, 
    e.Salary
FROM ViewEmployeesBase e
JOIN ViewDeptBase d ON e.DeptID = d.DeptID;
GO

-- Query the view just like a regular table
SELECT * FROM View_EmpDetails;
GO

-- 2. Modifying Data Through an Updatable View
-- Create a simple view filtering only IT staff
CREATE VIEW View_ITStaff AS
SELECT EmpID, EmpName, Salary, DeptID
FROM ViewEmployeesBase
WHERE DeptID = 1;
GO

-- UPDATE data through the view
UPDATE View_ITStaff 
SET Salary = 98000.00 
WHERE EmpID = 101;
GO

-- Verify the update affected the base table
SELECT * FROM ViewEmployeesBase WHERE EmpID = 101;
GO

-- 3. Altering an Existing View (ALTER VIEW)
-- Modify View_EmpDetails to include the Email column
ALTER VIEW View_EmpDetails AS
SELECT 
    e.EmpID, 
    e.EmpName, 
    d.DeptName, 
    e.Salary,
    e.Email -- Newly added column
FROM ViewEmployeesBase e
JOIN ViewDeptBase d ON e.DeptID = d.DeptID;
GO

-- Verify updated view structure
SELECT * FROM View_EmpDetails;
GO

-- 4. Creating a Schema-Bound View (WITH SCHEMABINDING)
CREATE VIEW View_SchemaBound
WITH SCHEMABINDING
AS
SELECT EmpID, EmpName, Salary
FROM dbo.ViewEmployeesBase
WHERE DeptID = 1;
GO

-- TEST: Trying to drop ViewEmployeesBase now will FAIL because of SCHEMABINDING
-- DROP TABLE ViewEmployeesBase; 
-- Error: Cannot drop table 'ViewEmployeesBase' because it is being referenced by object 'View_SchemaBound'.
GO

-- 5. Creating an Encrypted View (WITH ENCRYPTION)
CREATE VIEW View_Encrypted
WITH ENCRYPTION
AS
SELECT EmpID, EmpName, Salary, Email
FROM ViewEmployeesBase;
GO

-- Attempting to view the definition using sp_helptext will show that it is encrypted
-- EXEC sp_helptext 'View_Encrypted';
GO

-- 6. Dropping a View (DROP VIEW)
-- Drop the encrypted view
DROP VIEW View_Encrypted;
GO