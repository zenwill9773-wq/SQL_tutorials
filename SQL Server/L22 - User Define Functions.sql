USE CompanyDB;
GO

-- ==========================================
-- 0. SETUP: Cleanup and Base Tables
-- ==========================================
IF OBJECT_ID('dbo.CalculateBonus', 'FN') IS NOT NULL DROP FUNCTION dbo.CalculateBonus;
IF OBJECT_ID('dbo.GetEmployeesByDept', 'IF') IS NOT NULL DROP FUNCTION dbo.GetEmployeesByDept;
IF OBJECT_ID('dbo.GetHighEarnersReport', 'TF') IS NOT NULL DROP FUNCTION dbo.GetHighEarnersReport;
IF OBJECT_ID('UDF_Employees', 'U') IS NOT NULL DROP TABLE UDF_Employees;
GO

CREATE TABLE UDF_Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptName VARCHAR(50),
    Salary DECIMAL(10,2),
    Rating INT -- 1 to 5
);

INSERT INTO UDF_Employees (EmpID, EmpName, DeptName, Salary, Rating) VALUES 
(1, 'Alice Smith', 'IT', 95000.00, 5),
(2, 'Bob Jones', 'HR', 55000.00, 3),
(3, 'Charlie Brown', 'IT', 90000.00, 4),
(4, 'Diana Prince', 'Finance', 110000.00, 5),
(5, 'Evan Wright', 'HR', 48000.00, 2);
GO


-- ==========================================
-- 1. SCALAR FUNCTION
-- ==========================================
-- Returns a single value based on input parameters.
CREATE FUNCTION dbo.CalculateBonus (@Salary DECIMAL(10,2), @Rating INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Bonus DECIMAL(10,2);

    SET @Bonus = CASE 
        WHEN @Rating = 5 THEN @Salary * 0.20
        WHEN @Rating = 4 THEN @Salary * 0.15
        WHEN @Rating = 3 THEN @Salary * 0.10
        ELSE @Salary * 0.05
    END;

    RETURN @Bonus;
END;
GO

-- TEST SCALAR FUNCTION: Always prefix UDFs with schema name (e.g., dbo.)
SELECT 
    EmpName, 
    Salary, 
    Rating, 
    dbo.CalculateBonus(Salary, Rating) AS CalculatedBonus
FROM UDF_Employees;
GO


-- ==========================================
-- 2. INLINE TABLE-VALUED FUNCTION (TVF)
-- ==========================================
-- Returns a table resulting from a single SELECT statement. 
-- Notice there is no BEGIN...END block.
CREATE FUNCTION dbo.GetEmployeesByDept (@TargetDept VARCHAR(50))
RETURNS TABLE
AS
RETURN (
    SELECT EmpID, EmpName, Salary, Rating
    FROM UDF_Employees
    WHERE DeptName = @TargetDept
);
GO

-- TEST INLINE TVF: Query it just like a regular table or view
SELECT * 
FROM dbo.GetEmployeesByDept('IT');
GO


-- ==========================================
-- 3. MULTI-STATEMENT TABLE-VALUED FUNCTION (MSTVF)
-- ==========================================
-- Returns a table constructed procedurally using BEGIN...END.
CREATE FUNCTION dbo.GetHighEarnersReport (@ThresholdSalary DECIMAL(10,2))
RETURNS @ReportTable TABLE (
    EmployeeID INT,
    FullName VARCHAR(50),
    Department VARCHAR(50),
    CompensationTier VARCHAR(20)
)
AS
BEGIN
    -- Insert rows programmatically into the return table variable
    INSERT INTO @ReportTable (EmployeeID, FullName, Department, CompensationTier)
    SELECT 
        EmpID, 
        EmpName, 
        DeptName, 
        CASE 
            WHEN Salary >= 100000 THEN 'Tier 1 - Executive'
            ELSE 'Tier 2 - Professional'
        END
    FROM UDF_Employees
    WHERE Salary >= @ThresholdSalary;

    -- Return the populated table variable to the caller
    RETURN;
END;
GO

-- TEST MULTI-STATEMENT TVF
SELECT * 
FROM dbo.GetHighEarnersReport(60000.00);
GO