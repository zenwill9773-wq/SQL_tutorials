USE CompanyDB;
GO

-- 0. Cleanup existing test tables if they exist
IF OBJECT_ID('Employees_Demo', 'U') IS NOT NULL DROP TABLE Employees_Demo;
IF OBJECT_ID('Departments_Demo', 'U') IS NOT NULL DROP TABLE Departments_Demo;
GO

-- ==========================================
-- 1. SETUP: Create Parent and Child Tables
-- ==========================================

-- Parent Table: Departments (Uses Primary Key)
CREATE TABLE Departments_Demo (
    DeptID INT PRIMARY KEY,              -- Primary Key: Unique & Not Null identifier
    DeptName VARCHAR(50) NOT NULL
);
GO

-- Child Table: Employees (Uses Foreign Key referencing Departments)
CREATE TABLE Employees_Demo (
    EmpID INT PRIMARY KEY,               -- Primary Key for Employees
    EmpName VARCHAR(50) NOT NULL,
    DeptID INT,                          -- Foreign Key column
    -- Defining the Foreign Key constraint
    CONSTRAINT FK_Emp_Dept FOREIGN KEY (DeptID) 
    REFERENCES Departments_Demo(DeptID)
);
GO


-- ==========================================
-- 2. SUCCESS SCENARIOS
-- ==========================================

-- A. Insert valid parent records into Departments
INSERT INTO Departments_Demo (DeptID, DeptName) VALUES (1, 'Engineering');
INSERT INTO Departments_Demo (DeptID, DeptName) VALUES (2, 'Marketing');

-- B. Insert valid child records into Employees (Matching existing DeptIDs 1 and 2)
INSERT INTO Employees_Demo (EmpID, EmpName, DeptID) VALUES (101, 'Alice Smith', 1);
INSERT INTO Employees_Demo (EmpID, EmpName, DeptID) VALUES (102, 'Bob Jones', 2);

-- C. Insert a child record with a NULL Foreign Key (Allowed unless DeptID has a NOT NULL constraint)
INSERT INTO Employees_Demo (EmpID, EmpName, DeptID) VALUES (103, 'Charlie Brown', NULL);

-- View successful data
SELECT * FROM Departments_Demo;
SELECT * FROM Employees_Demo;
GO


-- ==========================================
-- 3. ERROR SCENARIOS (Uncomment to test)
-- ==========================================

-- ❌ ERROR 1: Foreign Key Violation (Parent does not exist)
-- Trying to insert an employee into Department ID 99, which has not been created.
/*
INSERT INTO Employees_Demo (EmpID, EmpName, DeptID) 
VALUES (104, 'David Miller', 99);
-- ERROR MESSAGE: 
-- The INSERT statement conflicted with the FOREIGN KEY constraint "FK_Emp_Dept". 
-- The conflict occurred in database "CompanyDB", table "dbo.Departments_Demo", column 'DeptID'.
*/


-- ❌ ERROR 2: Referential Integrity Violation on Delete (Restricting Parent Deletion)
-- Trying to delete Department 1 while employee Alice (EmpID 101) is still assigned to it.
/*
DELETE FROM Departments_Demo 
WHERE DeptID = 1;
-- ERROR MESSAGE:
-- The DELETE statement conflicted with the REFERENCE constraint "FK_Emp_Dept". 
-- The conflict occurred in database "CompanyDB", table "dbo.Employees_Demo", column 'DeptID'.
*/


-- ❌ ERROR 3: Primary Key Violation (Duplicate Key)
-- Trying to insert a department with an ID (1) that already exists.
/*
INSERT INTO Departments_Demo (DeptID, DeptName) 
VALUES (1, 'Human Resources');
-- ERROR MESSAGE:
-- Violation of PRIMARY KEY constraint 'PK__Departme__0148CAAE1A2B3C4D'. 
-- Cannot insert duplicate key in object 'dbo.Departments_Demo'. The duplicate key value is (1).
*/


-- ❌ ERROR 4: Primary Key Violation (NULL Value)
-- Trying to insert a record into the primary key column with a NULL value.
/*
INSERT INTO Employees_Demo (EmpID, EmpName, DeptID) 
VALUES (NULL, 'Eva Green', 2);
-- ERROR MESSAGE:
-- Cannot insert the value NULL into column 'EmpID', table 'CompanyDB.dbo.Employees_Demo'; 
-- column does not allow nulls. INSERT fails.
*/