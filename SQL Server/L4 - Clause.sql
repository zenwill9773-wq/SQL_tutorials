USE CompanyDB;
GO

-- Recreate or ensure the Staff table exists with sample data
IF OBJECT_ID('Staff', 'U') IS NOT NULL
    DROP TABLE Staff;

CREATE TABLE Staff (
    StaffID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DeptName VARCHAR(50),
    Salary DECIMAL(10, 2)
);
GO

INSERT INTO Staff (FirstName, LastName, DeptName, Salary) VALUES 
('Alice', 'Smith', 'IT', 85000.00),
('Bob', 'Jones', 'HR', 60000.00),
('Charlie', 'Brown', 'IT', 90000.00),
('Diana', 'Prince', 'Finance', 75000.00),
('Evan', 'Wright', 'HR', 65000.00),
('Fiona', 'Gallagher', 'Finance', 72000.00);
GO

-- Find all staff members working in the IT department
SELECT StaffID, FirstName, LastName, DeptName, Salary
FROM Staff
WHERE DeptName = 'IT';
GO

-- Calculate the average salary for each department
SELECT DeptName, AVG(Salary) AS AverageSalary
FROM Staff
GROUP BY DeptName;
GO

-- Find departments where the average salary is greater than 70,000
SELECT DeptName, AVG(Salary) AS AverageSalary
FROM Staff
GROUP BY DeptName
HAVING AVG(Salary) > 70000;
GO

-- List all staff ordered by Salary from highest to lowest
SELECT FirstName, LastName, Salary
FROM Staff
ORDER BY Salary DESC;
GO

-- Retrieve the top 3 highest-paid employees
SELECT TOP 3 FirstName, LastName, Salary
FROM Staff
ORDER BY Salary DESC;
GO

-- Find all unique department names present in the table
SELECT DISTINCT DeptName
FROM Staff;
GO

SELECT StaffID, FirstName, LastName, Salary
FROM Staff
ORDER BY Salary DESC
OFFSET 2 ROWS          -- Skip the first 2 rows
FETCH NEXT 3 ROWS ONLY; -- Fetch the next 3 rows
GO