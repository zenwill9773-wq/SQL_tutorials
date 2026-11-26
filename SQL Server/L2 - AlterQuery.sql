USE CompanyDB;
GO

-- Add an Email column to the Employees table
ALTER TABLE Employees
ADD Email VARCHAR(100);
GO

-- Increase the email length to 150 characters and enforce NOT NULL
ALTER TABLE Employees
ALTER COLUMN Email VARCHAR(150) NOT NULL;
GO

-- Rename the 'Employees' table to 'Staff'
EXEC sp_rename 'Employees', 'Staff';

-- Rename the 'Department' column in the 'Staff' table to 'DeptName'
EXEC sp_rename 'Staff.Department', 'DeptName', 'COLUMN';

-- Remove the Email column from the table
ALTER TABLE Employees
DROP COLUMN Email;
GO

-- Verify the final table structure and data
SELECT * FROM Employees;
GO

-- After Constraints Topics
-- Add a Check constraint to ensure Salary cannot be negative or zero
ALTER TABLE Employees
ADD CONSTRAINT CK_Employee_Salary CHECK (Salary > 0);
GO

-- Add a Default constraint so new hires get a default department if omitted
ALTER TABLE Employees
ADD CONSTRAINT DF_Department DEFAULT 'General' FOR Department;
GO

-- Remove the salary check constraint
ALTER TABLE Employees
DROP CONSTRAINT CK_Employee_Salary;
GO