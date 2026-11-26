
-- 1. Basic Manipulation & Whitespace
-- TRIM([characters FROM] string) – Removes trailing and leading spaces (or specified characters) from a string.
SELECT TRIM('   SQL Server   ') AS Result;

-- LTRIM(string) – Removes leading spaces from the left side of a string.
SELECT LTRIM('   SQL Server') AS Result;

-- RTRIM(string) – Removes trailing spaces from the right side of a string.
SELECT RTRIM('SQL Server   ') AS Result;

-- LOWER(string) – Converts all characters in a string to lowercase.
SELECT LOWER('SQL Server') AS Result;

-- UPPER(string) – Converts all characters in a string to uppercase.
SELECT UPPER('sql server') AS Result;

-- REVERSE(string) – Reverses the order of characters in a string.
SELECT REVERSE('Database') AS Result;

-- SPACE(integer) – Returns a string containing the specified number of spaces.
SELECT 'Hello' + SPACE(3) + 'World' AS Result;

-- REPLICATE(string, integer) – Repeats a string value a specified number of times.
SELECT REPLICATE('0', 5) AS Result;

-- 2. Search & Positioning
 -- CHARINDEX(expressionToFind, expressionToSearch [, start_location]) – Returns the starting 1-based position of a substring inside a target string.
SELECT CHARINDEX('Server', 'Microsoft SQL Server') AS Result;

-- PATINDEX('%pattern%', expression) – Returns the starting position of the first occurrence of a pattern in a string (supports wildcard matching).
SELECT PATINDEX('%[0-9]%', 'Order123XYZ') AS Result;

-- STRING_SPLIT(string, separator [, enable_ordinal]) – A table-valued function that splits a string into rows based on a specified delimiter character.
SELECT value FROM STRING_SPLIT('Apple,Banana,Orange', ',');

-- 3. Extraction & Substrings
-- SUBSTRING(string, start, length) – Extracts a portion of a string starting at a specific position for a designated length.
SELECT SUBSTRING('SQL Server', 1, 3) AS Result;

-- LEFT(string, integer) – Returns the specified number of characters from the left side of a string.
SELECT LEFT('Database', 4) AS Result;

-- RIGHT(string, integer) – Returns the specified number of characters from the right side of a string.
SELECT RIGHT('Database', 4) AS Result;

-- 4. Modification & Replacement
-- REPLACE(string, string_to_replace, replacement_string) – Replaces all occurrences of a specified string with a new string value.
SELECT REPLACE('www.sql-test.com', 'test', 'prod') AS Result;

-- STUFF(string, start, length, new_string) – Deletes a specified length of characters from a string and inserts a new substring at the specified starting point.
SELECT STUFF('abcdef', 2, 3, 'XYZ') AS Result;

-- TRANSLATE(input_string, characters, translations) – Replaces individual characters in a string with target characters one-to-one (easier alternative to nested REPLACE calls).
SELECT TRANSLATE('2*[3+4]/{7}', '[]{}', '()()') AS Result;

-- 5. String Joining & Aggregation
-- CONCAT(val1, val2, ...) – Joins two or more string values into a single string (automatically converts NULL values to empty strings).
SELECT CONCAT('SQL', ' ', 'Server', NULL) AS Result;

-- CONCAT_WS(separator, val1, val2, ...) – Concatenates string values with a designated separator, skipping NULL values.
SELECT CONCAT_WS('-', '2026', '10', '30') AS Result;

-- STRING_AGG(expression, separator) [WITHIN GROUP (ORDER BY ...)] – An aggregate function that concatenates row values from a column into a single delimited string.
SELECT STRING_AGG(name, ', ') AS Result FROM employees;

-- 6. Length & Inspection
-- LEN(string) – Returns the number of characters in a string (excludes trailing spaces).
SELECT LEN('SQL Server   ') AS Result;

-- DATALENGTH(expression) – Returns the total number of bytes used to store the expression (useful for comparing VARCHAR vs. NVARCHAR).
SELECT DATALENGTH(N'SQL') AS Result;

-- ASCII(character) – Returns the ASCII code point value of the leftmost character in an expression.
SELECT ASCII('A') AS Result;

-- CHAR(integer) – Converts an ASCII code point integer (0–255) into its corresponding character.
SELECT CHAR(65) AS Result;

-- UNICODE(ncharacter) – Returns the Unicode integer value for the first character of an expression.
SELECT UNICODE('A') AS Result;

-- NCHAR(integer) – Returns the Unicode character corresponding to a given integer code point.
SELECT NCHAR(945) AS Result;
