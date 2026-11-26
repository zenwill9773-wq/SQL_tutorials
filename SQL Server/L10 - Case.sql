USE CompanyDB;
GO

-- Cleanup existing table if it exists
IF OBJECT_ID('EmployeePerformance', 'U') IS NOT NULL 
    DROP TABLE EmployeePerformance;
GO

-- Create table
CREATE TABLE EmployeePerformance (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2),
    PerformanceRating INT -- 1 to 5 scale
);
GO

-- Insert sample records
INSERT INTO EmployeePerformance (EmpID, EmpName, Salary, PerformanceRating) VALUES 
(1, 'Alice Smith', 95000.00, 5),
(2, 'Bob Jones', 55000.00, 3),
(3, 'Charlie Brown', 42000.00, 2),
(4, 'Diana Prince', 120000.00, 4),
(5, 'Evan Wright', 35000.00, 1);
GO

-- 1. The Searched CASE Statement
-- Categorize employees into salary brackets and calculate a bonus
SELECT 
    EmpName,
    Salary,
    CASE 
        WHEN Salary >= 100000 THEN 'Executive'
        WHEN Salary >= 60000 AND Salary < 100000 THEN 'Senior'
        WHEN Salary >= 40000 AND Salary < 60000 THEN 'Mid-Level'
        ELSE 'Junior'
    END AS SalaryBracket,
    -- Calculate bonus based on salary tier
    CASE 
        WHEN Salary >= 100000 THEN Salary * 0.15
        WHEN Salary >= 60000 THEN Salary * 0.10
        ELSE Salary * 0.05
    END AS BonusAmount
FROM EmployeePerformance;
GO

-- 2. The Simple CASE Statement
-- Translate numeric performance ratings into text descriptions
SELECT 
    EmpName,
    PerformanceRating,
    CASE PerformanceRating
        WHEN 5 THEN 'Outstanding'
        WHEN 4 THEN 'Exceeds Expectations'
        WHEN 3 THEN 'Meets Expectations'
        WHEN 2 THEN 'Needs Improvement'
        WHEN 1 THEN 'Unsatisfactory'
        ELSE 'Not Rated'
    END AS PerformanceDescription
FROM EmployeePerformance;
GO

-- 3. Using CASE Inside ORDER BY
-- Sort employees by performance description priority rather than numeric value
SELECT EmpName, PerformanceRating
FROM EmployeePerformance
ORDER BY 
    CASE PerformanceRating
        WHEN 5 THEN 1
        WHEN 4 THEN 2
        WHEN 3 THEN 3
        WHEN 2 THEN 4
        WHEN 1 THEN 5
        ELSE 6
    END ASC;
GO



USE CompanyDB;
GO

-- Cleanup existing table if it exists
IF OBJECT_ID('StaffBonuses', 'U') IS NOT NULL 
    DROP TABLE StaffBonuses;
GO

-- Create table
CREATE TABLE StaffBonuses (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    BaseSalary DECIMAL(10,2),
    PerformanceRating INT,
    Bonus DECIMAL(10,2),
    Category VARCHAR(50)
);
GO

-- Insert initial records (Bonus and Category are left NULL or unassigned)
INSERT INTO StaffBonuses (EmpID, EmpName, BaseSalary, PerformanceRating) VALUES 
(1, 'Alice Smith', 90000.00, 5),
(2, 'Bob Jones', 50000.00, 3),
(3, 'Charlie Brown', 70000.00, 4);
GO

-- 1. Using CASE Inside an UPDATE Statement
-- Dynamically calculate and update bonuses based on the employee's performance rating
UPDATE StaffBonuses
SET Bonus = CASE 
    WHEN PerformanceRating = 5 THEN BaseSalary * 0.20  -- 20% bonus for rating 5
    WHEN PerformanceRating = 4 THEN BaseSalary * 0.15  -- 15% bonus for rating 4
    ELSE BaseSalary * 0.05                             -- 5% bonus for all others
END;
GO

-- Verify the update results
SELECT EmpID, EmpName, PerformanceRating, BaseSalary, Bonus 
FROM StaffBonuses;
GO