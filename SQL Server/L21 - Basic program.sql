USE CompanyDB;
GO

-- ==========================================
-- 1. DECLARE AND ASSIGN VARIABLES
-- ==========================================
-- Use DECLARE to create local variables starting with '@'
DECLARE @EmployeeID INT = 101;
DECLARE @BaseSalary DECIMAL(10,2) = 65000.00;
DECLARE @PerformanceScore INT = 88;
DECLARE @BonusRate DECIMAL(4,2);
DECLARE @Message VARCHAR(255);

PRINT '--- 1. Variable Declaration Completed ---';
GO

-- ==========================================
-- 2. CONDITIONAL LOGIC: IF ... ELSE & BEGIN ... END
-- ==========================================
DECLARE @Score INT = 82;

PRINT '--- 2. IF...ELSE Conditional Demonstration ---';

IF @Score >= 90
BEGIN
    PRINT 'Rating: Exceptional';
    PRINT 'Bonus multiplier applied: 20%';
END
ELSE IF @Score >= 75
BEGIN
    PRINT 'Rating: Satisfactory';
    PRINT 'Bonus multiplier applied: 10%';
END
ELSE
BEGIN
    PRINT 'Rating: Needs Improvement';
    PRINT 'Bonus multiplier applied: 0%';
END
GO

-- ==========================================
-- 3. THE CASE STATEMENT (Conditional Expressions)
-- ==========================================
DECLARE @DepartmentCode CHAR(3) = 'IT';
DECLARE @DepartmentName VARCHAR(50);

-- Using a CASE statement to assign a value to a variable
SET @DepartmentName = CASE @DepartmentCode
    WHEN 'IT' THEN 'Information Technology'
    WHEN 'HR' THEN 'Human Resources'
    WHEN 'FIN' THEN 'Finance'
    ELSE 'General Operations'
END;

PRINT '--- 3. CASE Statement Demonstration ---';
PRINT 'Department Code: ' + @DepartmentCode;
PRINT 'Resolved Name: ' + @DepartmentName;
GO

-- ==========================================
-- 4. ITERATION: THE WHILE LOOP
-- ==========================================
DECLARE @Counter INT = 1;

PRINT '--- 4. WHILE Loop Demonstration ---';

WHILE @Counter <= 5
BEGIN
    PRINT 'Current Loop Iteration: ' + CAST(@Counter AS VARCHAR(2));
    
    -- Conditional check inside a loop (BREAK / CONTINUE)
    IF @Counter = 3
    BEGIN
        PRINT '   --> Reached iteration 3, skipping rest of this loop via CONTINUE...';
        SET @Counter = @Counter + 1;
        CONTINUE; -- Skips the remaining statements and goes to the next iteration
    END

    -- Increment counter
    SET @Counter = @Counter + 1;
END

PRINT 'While loop execution completed.';
GO