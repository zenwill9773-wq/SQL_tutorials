-- 1. Current Date & Time Functions
-- GETDATE() — Returns the current database system date and time as a datetime value (includes fractional seconds up to milliseconds).
SELECT GETDATE() AS CurrentDateTime;

-- SYSDATETIME() — Returns the current date and time as a datetime2(7) value, providing higher fractional-second precision (nanoseconds) than GETDATE().
SELECT SYSDATETIME() AS PreciseDateTime;

-- GETUTCDATE() — Returns the current UTC (Coordinated Universal Time) date and time as a datetime value.
SELECT GETUTCDATE() AS UtcDateTime;

-- CURRENT_TIMESTAMP — An ANSI-SQL compliant synonym for GETDATE().
SELECT CURRENT_TIMESTAMP AS CurrentTime;

-- 2. Date Part Extraction Functions
-- YEAR(date) — Returns the integer representing the year part of a date.
SELECT YEAR('2026-10-30') AS ReleaseYear;

-- MONTH(date) — Returns the integer representing the month (1–12).
SELECT MONTH('2026-10-30') AS ReleaseMonth;

-- DAY(date) — Returns the integer representing the day of the month (1–31).
SELECT DAY('2026-10-30') AS ReleaseDay;

-- DATEPART(interval, date) — Returns an integer for a specified datepart (e.g., quarter, week, dayofyear, hour).
SELECT DATEPART(week, '2026-10-30') AS WeekNumber;

-- DATENAME(interval, date) — Returns a character string representing the specified datepart (e.g., full month name like 'October' or weekday like 'Friday').
SELECT DATENAME(month, '2026-10-30') AS MonthName;

-- 3. Date Arithmetic & Differences
-- DATEADD(interval, number, date) — Adds or subtracts a specified number of date intervals (e.g., day, month, year) to a date.
SELECT DATEADD(day, 30, '2026-10-30') AS FutureDate;

-- DATEDIFF(interval, start_date, end_date) — Calculates the number of boundary crossings between two dates for a given interval.
SELECT DATEDIFF(month, '2026-01-01', '2026-10-30') AS MonthsElapsed;

-- 4. Date Construction & Validation
-- DATEFROMPARTS(year, month, day) — Constructs a date value from individual integer components, handling validation automatically.
SELECT DATEFROMPARTS(2026, 10, 30) AS ConstructedDate;

-- ISDATE(expression) — Evaluates an expression and returns 1 if it's a valid date/time value, or 0 if it is not.
SELECT ISDATE('2026-10-30') AS IsValid, ISDATE('NotADate') AS IsInvalid;

-- 5. Formatting & Conversion
-- CAST(expression AS datatype) / CONVERT(datatype, expression, style) — Standard ways to convert datatypes. CONVERT includes a third style parameter for custom date formatting.
SELECT CONVERT(VARCHAR(10), GETDATE(), 103) AS FormattedDate;

-- FORMAT(value, format, [culture]) — Offers flexible, .NET-style formatting for dates (though it can carry a slight performance overhead on large rowsets compared to CONVERT).
SELECT FORMAT(GETDATE(), 'dddd, MMMM dd, yyyy') AS LongDate;


