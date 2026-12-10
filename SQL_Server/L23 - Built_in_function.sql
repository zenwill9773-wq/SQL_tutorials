USE CompanyDB;
GO

-- ==========================================
-- 1. STRING FUNCTIONS
-- ==========================================
PRINT '=== 1. STRING FUNCTIONS ===';

SELECT 
    -- UPPER / LOWER: Change text case
    UPPER('alice smith') AS UpperName,
    LOWER('BOB JONES') AS LowerName,

    -- LEN: Get character length (excluding trailing spaces)
    LEN('SQL Server Developer    ') AS TextLength,

    -- SUBSTRING: Extract a portion of a string (string, start_pos, length)
    SUBSTRING('Transact-SQL', 1, 9) AS SubstringResult,

    -- REPLACE: Replace occurrences of a substring
    REPLACE('www.sql-tutorial.com', 'sql', 'tsql') AS ReplacedText,

    -- CONCAT: Join multiple strings together (automatically handles NULLs as empty strings)
    CONCAT('Hello, ', 'World!', ' Welcome to ', 2026) AS ConcatResult;
GO


-- ==========================================
-- 2. NUMERIC & MATH FUNCTIONS
-- ==========================================
PRINT '=== 2. NUMERIC & MATH FUNCTIONS ===';

SELECT 
    -- ABS: Returns the absolute (positive) value
    ABS(-125.50) AS AbsoluteValue,

    -- ROUND: Rounds a numeric value to a specified precision (number, decimals)
    ROUND(123.4567, 2) AS RoundedValue,

    -- CEILING: Rounds up to the next greatest integer
    CEILING(45.12) AS CeilingValue,

    -- FLOOR: Rounds down to the next smallest integer
    FLOOR(45.89) AS FloorValue,

    -- POWER: Returns the value raised to the specified power (base, exponent)
    POWER(3, 4) AS PowerResult; -- 3^4 = 81
GO


-- ==========================================
-- 3. DATE AND TIME FUNCTIONS
-- ==========================================
PRINT '=== 3. DATE AND TIME FUNCTIONS ===';

DECLARE @CurrentDateTime DATETIME = GETDATE();

SELECT 
    -- GETDATE: Returns current system date and time
    @CurrentDateTime AS CurrentTimestamp,

    -- YEAR, MONTH, DAY: Extract parts of a date
    YEAR(@CurrentDateTime) AS CurrentYear,
    MONTH(@CurrentDateTime) AS CurrentMonth,
    DAY(@CurrentDateTime) AS CurrentDay,

    -- DATEADD: Add or subtract time intervals (interval, number, date)
    DATEADD(month, 3, '2026-01-15') AS DatePlus3Months,

    -- DATEDIFF: Calculate the difference between two dates (interval, startdate, enddate)
    DATEDIFF(year, '1995-05-20', GETDATE()) AS AgeInYears,

    -- FORMAT: Format dates into readable strings
    FORMAT(GETDATE(), 'dddd, MMMM dd, yyyy') AS FormattedDateString;
GO


-- ==========================================
-- 4. LOGICAL, NULL-HANDLING & UTILITY FUNCTIONS
-- ==========================================
PRINT '=== 4. LOGICAL & NULL-HANDLING FUNCTIONS ===';

-- Setup temporary demonstration data
DECLARE @MiddleName VARCHAR(50) = NULL;
DECLARE @PreferredName VARCHAR(50) = NULL;
DECLARE @FirstName VARCHAR(50) = 'Jonathan';

SELECT 
    -- ISNULL: Replaces NULL with a specified replacement value
    ISNULL(@MiddleName, 'No Middle Name Provided') AS SafeMiddleName,

    -- COALESCE: Returns the first non-NULL value in the list
    COALESCE(@PreferredName, @MiddleName, @FirstName) AS FirstAvailableName,

    -- NEWID: Generates a unique GUID (Globally Unique Identifier)
    NEWID() AS UniqueIdentifierValue,

    -- HOST_NAME: Returns the computer name of the current client
    HOST_NAME() AS ClientHostName,

    -- SYSTEM_USER: Returns the login name of the current user
    SYSTEM_USER AS CurrentSystemUser;
GO