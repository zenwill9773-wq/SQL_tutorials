USE CompanyDB;
GO

-- Cleanup existing tables if they exist
IF OBJECT_ID('SubqEmployees', 'U') IS NOT NULL DROP TABLE SubqEmployees;
IF OBJECT_ID('SubqDepartments', 'U') IS NOT NULL DROP TABLE SubqDepartments;
GO

-- Create Departments Table
CREATE TABLE SubqDepartments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

INSERT INTO SubqDepartments (DeptID, DeptName, Location) VALUES 
(1, 'IT', 'New York'),
(2, 'HR', 'Chicago'),
(3, 'Finance', 'New York'),
(4, 'Research', 'Boston'); -- Research has no employees
GO

-- Create Employees Table
CREATE TABLE SubqEmployees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptName VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO SubqEmployees (EmpID, EmpName, DeptName, Salary) VALUES 
(101, 'Alice', 'IT', 90000.00),
(102, 'Bob', 'HR', 55000.00),
(103, 'Charlie', 'IT', 95000.00),
(104, 'Diana', 'Finance', 75000.00),
(105, 'Evan', 'HR', 60000.00),
(106, 'Fiona', 'Finance', 80000.00);
GO

-- 1. Single-Row Subquery
-- Find employees who earn more than the company's average salary
SELECT EmpName, Salary
FROM SubqEmployees
WHERE Salary > (SELECT AVG(Salary) FROM SubqEmployees);
GO

-- 2. Multi-Row Subquery (using IN)
-- Find employees who work in departments located in 'New York'
SELECT EmpName, DeptName
FROM SubqEmployees
WHERE DeptName IN (
    SELECT DeptName 
    FROM SubqDepartments 
    WHERE Location = 'New York'
);
GO

-- 3. Correlated Subquery
-- Find employees whose salary is greater than the average salary of their OWN department
SELECT e1.EmpName, e1.DeptName, e1.Salary
FROM SubqEmployees e1
WHERE e1.Salary > (
    SELECT AVG(e2.Salary)
    -- , e2.DeptName
    FROM SubqEmployees e2
    -- GROUP BY e2.DeptName
    WHERE e2.DeptName = e1.DeptName
);
GO

-- 4. Subquery in the FROM Clause (Derived Table)
-- Calculate statistics on department averages using a derived table
SELECT DeptSummary.DeptName, DeptSummary.AverageSalary
FROM (
    SELECT DeptName, AVG(Salary) AS AverageSalary
    FROM SubqEmployees
    GROUP BY DeptName
) AS DeptSummary
WHERE DeptSummary.AverageSalary > 70000;
GO

-- 5. Subquery with EXISTS / NOT EXISTS
-- Find departments that currently have active employees assigned to them
SELECT DeptName, Location
FROM SubqDepartments d
WHERE EXISTS (
    SELECT 1 
    FROM SubqEmployees e 
    WHERE e.DeptName = d.DeptName
);
GO