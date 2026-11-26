-- Create a new Database
CREATE DATABASE CompanyDB;
GO

-- Switch context to the new Database
USE CompanyDB;
GO

IF OBJECT_ID('Employees', 'U') IS NOT NULL DROP TABLE Employees;
-- Create an Employees Table
CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1),
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10, 2),
    HireDate DATE
);
GO

-- Insert single rows into the Employees table
INSERT INTO Employees (FirstName, LastName, Department, Salary, HireDate) VALUES
    ('Jenny', 'Doe', 'IT', 75000.00, '2023-01-13');

-- Insert multiple rows into the Employees table
INSERT INTO Employees (FirstName, LastName, Department, Salary, HireDate)
VALUES 
    ('John', 'Doe', 'IT', 75000.00, '2023-01-15'),
    ('Jane', 'Smith', 'HR', 65000.00, '2022-11-01'),
    ('Bob', 'Johnson', 'Finance', 72000.00, '2023-05-20');

-- View the inserted data
SELECT * FROM Employees;
GO

-- Give Bob Johnson a salary raise and update his department
UPDATE Employees
SET Salary = 78000.00, Department = 'Senior Finance'
WHERE EmployeeID = 4;

-- View data after the update
SELECT * FROM Employees;
GO

-- Remove Jane Smith's record from the table
DELETE FROM Employees
WHERE EmployeeID = 1;

-- View the final state of the table
SELECT * FROM Employees;
GO

-- Clear Table Data
TRUNCATE TABLE Employees

-- Deleting Table
DROP TABLE Employees;

-- Deleting Database
DROP DATABASE CompanyDB;
