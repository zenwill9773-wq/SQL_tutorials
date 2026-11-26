USE CompanyDB;
GO

-- 0. Cleanup existing tables if they exist
IF OBJECT_ID('StoreCustomers', 'U') IS NOT NULL DROP TABLE StoreCustomers;
IF OBJECT_ID('OnlineCustomers', 'U') IS NOT NULL DROP TABLE OnlineCustomers;
GO

-- 1. Create Tables
CREATE TABLE OnlineCustomers (
    CustomerID INT,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE StoreCustomers (
    CustomerID INT,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);
GO

-- 2. Insert Sample Data
-- Notice: Bob Jones and Charlie Brown are in BOTH tables.
-- Alice is ONLINE only. Diana is STORE only.
INSERT INTO OnlineCustomers (CustomerID, CustomerName, City) VALUES 
(1, 'Alice Smith', 'New York'),
(2, 'Bob Jones', 'Chicago'),
(3, 'Charlie Brown', 'Boston');

INSERT INTO StoreCustomers (CustomerID, CustomerName, City) VALUES 
(2, 'Bob Jones', 'Chicago'),
(3, 'Charlie Brown', 'Boston'),
(4, 'Diana Prince', 'Seattle');
GO

-- 1. The INTERSECT Operator
-- Find customers who shop BOTH online AND in-store
SELECT CustomerID, CustomerName, City FROM OnlineCustomers
INTERSECT
SELECT CustomerID, CustomerName, City FROM StoreCustomers;
GO

-- 2. The EXCEPT Operator
-- Find customers who shop ONLINE ONLY (not found in the Store table)
SELECT CustomerID, CustomerName, City FROM OnlineCustomers
EXCEPT
SELECT CustomerID, CustomerName, City FROM StoreCustomers;
GO

-- Reverse: Find customers who shop IN-STORE ONLY (not found in the Online table)
SELECT CustomerID, CustomerName, City FROM StoreCustomers
EXCEPT
SELECT CustomerID, CustomerName, City FROM OnlineCustomers;
GO