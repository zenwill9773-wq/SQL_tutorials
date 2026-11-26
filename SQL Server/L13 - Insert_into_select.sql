USE CompanyDB;
GO

-- Cleanup existing test tables if they exist
IF OBJECT_ID('EmployeesArchive', 'U') IS NOT NULL DROP TABLE EmployeesArchive;
IF OBJECT_ID('EmployeesSource', 'U') IS NOT NULL DROP TABLE EmployeesSource;
GO

-- ==========================================
-- 1. SETUP: Create Source Table and Populate Data
-- ==========================================
CREATE TABLE EmployeesSource (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptName VARCHAR(50),
    Salary DECIMAL(10,2),
    IsActive BIT
);
GO

INSERT INTO EmployeesSource (EmpID, EmpName, DeptName, Salary, IsActive) VALUES 
(1, 'Alice Smith', 'IT', 90000.00, 1),
(2, 'Bob Jones', 'HR', 55000.00, 0),        -- Inactive employee
(3, 'Charlie Brown', 'IT', 95000.00, 1),
(4, 'Diana Prince', 'Finance', 75000.00, 0); -- Inactive employee
GO

-- ==========================================
-- 2. SETUP: Create Target (Archive) Table
-- ==========================================
CREATE TABLE EmployeesArchive (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptName VARCHAR(50),
    ArchivedDate DATETIME DEFAULT GETDATE()
);
GO

-- ==========================================
-- 3. EXECUTE: INSERT INTO ... SELECT
-- ==========================================
-- Copy only inactive employees (IsActive = 0) from Source into Archive
INSERT INTO EmployeesArchive (EmpID, EmpName, DeptName)
SELECT EmpID, EmpName, DeptName
FROM EmployeesSource
WHERE IsActive = 0;
GO

-- ==========================================
-- 4. VERIFY RESULTS
-- ==========================================
-- View the contents of the target archive table
SELECT * FROM EmployeesArchive;
GO



USE CompanyDB;
GO

-- 1. Setup tables and data (from your script)
IF OBJECT_ID('permanent_users', 'U') IS NOT NULL DROP TABLE permanent_users;
IF OBJECT_ID('staging_users', 'U') IS NOT NULL DROP TABLE staging_users;

CREATE TABLE permanent_users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    signup_date DATE
);

CREATE TABLE staging_users (
    id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email_address VARCHAR(100),
    created_at DATE
);

INSERT INTO staging_users (id, first_name, last_name, email_address, created_at) VALUES
(101, 'Jane', 'Doe', 'jane.doe@example.com', '2026-01-05'),
(102, 'John', 'Smith', 'john.smith@example.com', '2026-01-12'),
(103, 'Alice', 'Jones', 'alice.j@example.com', '2025-12-25');
GO

-- 2. Modified Query using NOT EXISTS to prevent duplicate key crashes
INSERT INTO permanent_users (user_id, full_name, email, signup_date)
SELECT 
    s.id, 
    CONCAT(s.first_name, ' ', s.last_name), 
    s.email_address, 
    s.created_at
FROM 
    staging_users s
WHERE 
    s.created_at >= '2026-01-01'
    AND NOT EXISTS (
        SELECT 1 
        FROM permanent_users p 
        WHERE p.user_id = s.id
    );
GO

-- Verify results
SELECT * FROM permanent_users;
GO