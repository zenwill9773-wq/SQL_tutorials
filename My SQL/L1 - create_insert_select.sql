-- ==========================================
-- 1. DATABASE OPERATIONS
-- ==========================================

-- Create a new database safely if it doesn't already exist
CREATE DATABASE IF NOT EXISTS school_db;

-- Switch context to use the newly created database
USE school_db;


-- ==========================================
-- 2. TABLE CREATION
-- ==========================================

-- Drop the table if it exists (for clean re-runs)
DROP TABLE IF EXISTS students;

-- Create a table with various constraints (PRIMARY KEY, AUTO_INCREMENT, UNIQUE, NOT NULL)
CREATE TABLE students (
    student_id INT AUTO_INCREMENT ,
    first_name VARCHAR(50) ,
    last_name VARCHAR(50) ,
    email VARCHAR(100) ,
    age INT,
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================
-- 3. INSERT OPERATIONS (CREATE DATA)
-- ==========================================

-- Insert a single row
INSERT INTO students (first_name, last_name, email, age) 
VALUES ('Alice', 'Johnson', 'alice.johnson@email.com', 20);

-- Insert multiple rows in a single query
INSERT INTO students (first_name, last_name, email, age) VALUES 
('Bob', 'Smith', 'bob.smith@email.com', 22),
('Charlie', 'Brown', 'charlie.brown@email.com', 19),
('Diana', 'Prince', 'diana.prince@email.com', 21);


-- ==========================================
-- 4. SELECT OPERATIONS (READ DATA)
-- ==========================================

-- View all records and columns in the table
SELECT * FROM students;

-- Filter records using a WHERE clause
SELECT first_name, last_name, email 
FROM students 
WHERE age >= 21;

-- Sort records in descending order by age
SELECT * FROM students 
ORDER BY age DESC;

-- Limit the number of results returned
SELECT * FROM students 
LIMIT 2;


-- ==========================================
-- 5. UPDATE OPERATIONS (MODIFY DATA)
-- ==========================================

-- Update specific records (Always use WHERE to avoid updating the whole table!)
UPDATE students 
SET age = 23, email = 'bob.updated@email.com' 
WHERE student_id = 2;


-- ==========================================
-- 6. DELETE OPERATIONS (REMOVE DATA)
-- ==========================================

-- Delete a specific record based on a condition
DELETE FROM students 
WHERE student_id = 3;


-- ==========================================
-- 7. ALTER TABLE OPERATIONS (SCHEMA CHANGES)
-- ==========================================

-- Add a new column to an existing table
ALTER TABLE students 
ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';

-- Inspect the final table structure
DESCRIBE students;

-- View final data state
SELECT * FROM students;