USE CompanyDB;
GO

-- 0. Cleanup existing test table and procedures if they exist
IF OBJECT_ID('SP_Employees', 'U') IS NOT NULL DROP TABLE SP_Employees;
IF OBJECT_ID('dbo.usp_GetAllEmployees', 'P') IS NOT NULL DROP PROCEDURE dbo.usp_GetAllEmployees;
IF OBJECT_ID('dbo.usp_GetEmployeesByDept', 'P') IS NOT NULL DROP PROCEDURE dbo.usp_GetEmployeesByDept;
IF OBJECT_ID('dbo.usp_GetDepartmentPayroll', 'P') IS NOT NULL DROP PROCEDURE dbo.usp_GetDepartmentPayroll;
IF OBJECT_ID('dbo.usp_TransferEmployeeSalary', 'P') IS NOT NULL DROP PROCEDURE dbo.usp_TransferEmployeeSalary;
GO

-- Create Table
CREATE TABLE SP_Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptName VARCHAR(50),
    Salary DECIMAL(10,2)
);
GO

-- Insert Sample Data
INSERT INTO SP_Employees (EmpID, EmpName, DeptName, Salary) VALUES 
(1, 'Alice Smith', 'IT', 95000.00),
(2, 'Bob Jones', 'HR', 55000.00),
(3, 'Charlie Brown', 'IT', 90000.00),
(4, 'Diana Prince', 'Finance', 110000.00),
(5, 'Evan Wright', 'HR', 48000.00);
GO

-- 1. Basic Stored Procedure (No Parameters)
CREATE PROCEDURE dbo.usp_GetAllEmployees
AS
BEGIN
    -- Set NOCOUNT ON prevents extra result messages about the number of rows affected
    SET NOCOUNT ON;

    SELECT EmpID, EmpName, DeptName, Salary 
    FROM SP_Employees;
END;
GO

-- EXECUTION: How to call the procedure
EXEC dbo.usp_GetAllEmployees;
GO

-- 2. Stored Procedure with Input Parameters
CREATE PROCEDURE dbo.usp_GetEmployeesByDept
    @DepartmentName VARCHAR(50),
    @MinSalary DECIMAL(10,2) = 0.00 -- Optional parameter with a default value
AS
BEGIN
    SET NOCOUNT ON;

    SELECT EmpID, EmpName, DeptName, Salary
    FROM SP_Employees
    WHERE DeptName = @DepartmentName
      AND Salary >= @MinSalary;
END;
GO

-- EXECUTION: Call passing the required parameter
EXEC dbo.usp_GetEmployeesByDept @DepartmentName = 'IT', @MinSalary = 92000.00;
GO

-- 3. Stored Procedure with Output Parameters
CREATE PROCEDURE dbo.usp_GetDepartmentPayroll
    @DepartmentName VARCHAR(50),
    @TotalPayroll DECIMAL(10,2) OUTPUT -- OUTPUT keyword
AS
BEGIN
    SET NOCOUNT ON;

    -- Calculate total salary for the department and assign to output variable
    SELECT @TotalPayroll = SUM(Salary)
    FROM SP_Employees
    WHERE DeptName = @DepartmentName;

    -- Handle case where department doesn't exist or has no staff
    IF @TotalPayroll IS NULL
        SET @TotalPayroll = 0.00;
END;
GO

-- EXECUTION: Declare a variable to catch the output value
DECLARE @DeptTotal DECIMAL(10,2);

-- Call the procedure passing the variable with OUTPUT
EXEC dbo.usp_GetDepartmentPayroll 
    @DepartmentName = 'IT', 
    @TotalPayroll = @DeptTotal OUTPUT;

-- Display the returned output value
PRINT 'Total IT Department Payroll: $' + CAST(@DeptTotal AS VARCHAR(20));
GO

-- 4. Stored Procedure with Transactions & Error Handling (TRY...CATCH)
CREATE PROCEDURE dbo.usp_TransferEmployeeSalary
    @SourceEmpID INT,
    @TargetEmpID INT,
    @TransferAmount DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- Step 1: Deduct from source employee
        UPDATE SP_Employees 
        SET Salary = Salary - @TransferAmount
        WHERE EmpID = @SourceEmpID;

        -- Step 2: Add to target employee
        UPDATE SP_Employees 
        SET Salary = Salary + @TransferAmount
        WHERE EmpID = @TargetEmpID;

        -- Commit changes if both steps succeed
        COMMIT TRANSACTION;
        PRINT 'Salary transfer completed successfully.';

    END TRY
    BEGIN CATCH
        -- Rollback if an error occurs
        IF @@TRANCOUNT > 0
        BEGIN
            ROLLBACK TRANSACTION;
            PRINT 'Error encountered. Transaction rolled back.';
        END;

        -- Pass error details back to the caller
        THROW;
    END CATCH
END;
GO

-- EXECUTION: Test the procedure
EXEC dbo.usp_TransferEmployeeSalary @SourceEmpID = 2, @TargetEmpID = 5, @TransferAmount = 5000.00;
GO

-- Verify updated table data
SELECT * FROM SP_Employees;
GO