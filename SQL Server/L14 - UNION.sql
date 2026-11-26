USE CompanyDB;
GO

-- 0. Cleanup existing tables if they exist
IF OBJECT_ID('StoreCustomers', 'U') IS NOT NULL DROP TABLE StoreCustomers;
IF OBJECT_ID('OnlineCustomers', 'U') IS NOT NULL DROP TABLE OnlineCustomers;
GO

-- ==========================================
-- 1. SETUP: Create Tables and Sample Data
-- ==========================================

-- Table 1: Online Customers
CREATE TABLE OnlineCustomers (
    CustomerID INT,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

-- Table 2: In-Store Customers
CREATE TABLE StoreCustomers (
    CustomerID INT,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);
GO

-- Insert data (Notice that Bob Jones appears in BOTH tables)
INSERT INTO OnlineCustomers (CustomerID, CustomerName, City) VALUES 
(1, 'Alice Smith', 'New York'),
(2, 'Bob Jones', 'Chicago'),
(3, 'Charlie Brown', 'Boston');

INSERT INTO StoreCustomers (CustomerID, CustomerName, City) VALUES 
(2, 'Bob Jones', 'Chicago'),        -- Duplicate record across tables
(4, 'Diana Prince', 'Seattle'),
(5, 'Evan Wright', 'Austin');
GO

-- ==========================================
-- 2. DEMO: UNION (Removes Duplicates)
-- ==========================================
-- Combines both lists and automatically removes duplicate rows (Bob Jones appears once)
SELECT CustomerID, CustomerName, City FROM OnlineCustomers
UNION
SELECT CustomerID, CustomerName, City FROM StoreCustomers;
GO

-- ==========================================
-- 3. DEMO: UNION ALL (Keeps Duplicates)
-- ==========================================
-- Combines both lists and keeps all rows, including the duplicate entry for Bob Jones
SELECT CustomerID, CustomerName, City FROM OnlineCustomers
UNION ALL
SELECT CustomerID, CustomerName, City FROM StoreCustomers;
GO