USE CompanyDB;
GO

-- 0. Cleanup existing objects if they exist
IF OBJECT_ID('Invoices', 'U') IS NOT NULL DROP TABLE Invoices;
IF OBJECT_ID('Orders', 'U') IS NOT NULL DROP TABLE Orders;
IF OBJECT_ID('Seq_GlobalID', 'SYS') IS NOT NULL DROP SEQUENCE Seq_GlobalID;
IF OBJECT_ID('Seq_InvoiceNumber', 'SYS') IS NOT NULL DROP SEQUENCE Seq_InvoiceNumber;
GO

-- ==========================================
-- 1. BASIC SEQUENCE CREATION & USAGE
-- ==========================================

-- Create a basic sequence starting at 1000, incrementing by 1
CREATE SEQUENCE Seq_InvoiceNumber
    AS INT
    START WITH 1000
    INCREMENT BY 1;
GO

-- Retrieve the next value manually using NEXT VALUE FOR
SELECT NEXT VALUE FOR Seq_InvoiceNumber AS NextInvoiceNum;
SELECT NEXT VALUE FOR Seq_InvoiceNumber AS NextInvoiceNum;
GO


-- ==========================================
-- 2. USING A SEQUENCE WITH TABLES
-- ==========================================

CREATE TABLE Invoices (
    InvoiceID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    Amount DECIMAL(10,2)
);
GO

-- Insert records using the sequence explicitly in the INSERT statement
INSERT INTO Invoices (InvoiceID, CustomerName, Amount) 
VALUES 
(NEXT VALUE FOR Seq_InvoiceNumber, 'Acme Corp', 1500.00),
(NEXT VALUE FOR Seq_InvoiceNumber, 'Globex Inc', 2400.50);
GO

-- View the inserted invoices
SELECT * FROM Invoices;
GO


-- ==========================================
-- 3. ADVANCED SEQUENCE (Cycletest / Min / Max)
-- ==========================================

-- Create a sequence that loops back to MINVALUE when it hits MAXVALUE
CREATE SEQUENCE Seq_BatchCode
    AS INT
    START WITH 1
    INCREMENT BY 1
    MINVALUE 1
    MAXVALUE 3
    CYCLE -- Cycles back to 1 once it hits 3
    CACHE 10;
GO

-- Run this query 5 times to watch it cycle from 1 -> 2 -> 3 -> 1 -> 2
SELECT NEXT VALUE FOR Seq_BatchCode AS BatchNumber;
SELECT NEXT VALUE FOR Seq_BatchCode AS BatchNumber;
SELECT NEXT VALUE FOR Seq_BatchCode AS BatchNumber;
SELECT NEXT VALUE FOR Seq_BatchCode AS BatchNumber;
SELECT NEXT VALUE FOR Seq_BatchCode AS BatchNumber;
GO


-- ==========================================
-- 4. SHARING ONE SEQUENCE ACROSS MULTIPLE TABLES
-- ==========================================

-- Create a global sequence for generating primary keys across multiple tables
CREATE SEQUENCE Seq_GlobalID
    START WITH 5000
    INCREMENT BY 1;
GO

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE
);

CREATE TABLE Shipments (
    ShipmentID INT PRIMARY KEY,
    ShippedDate DATE
);
GO

-- Insert into Orders using the global sequence
INSERT INTO Orders (OrderID, OrderDate) 
VALUES (NEXT VALUE FOR Seq_GlobalID, GETDATE());

-- Insert into Shipments using the *same* global sequence
INSERT INTO Shipments (ShipmentID, ShippedDate) 
VALUES (NEXT VALUE FOR Seq_GlobalID, GETDATE());

-- Verify IDs (Orders will have 5000, Shipments will have 5001)
SELECT 'Order' AS SourceTable, OrderID AS ID FROM Orders
UNION ALL
SELECT 'Shipment' AS SourceTable, ShipmentID AS ID FROM Shipments;
GO


-- ==========================================
-- 5. ALTERING AND RESTARTING A SEQUENCE
-- ==========================================

-- Modify the increment and max value of an existing sequence
ALTER SEQUENCE Seq_InvoiceNumber
    INCREMENT BY 5;
GO

-- Test the new increment (previous was 1002, next should be 1007)
SELECT NEXT VALUE FOR Seq_InvoiceNumber AS IncrementedBy5;
GO

-- Manually restart/reset the sequence back to a specific value
ALTER SEQUENCE Seq_InvoiceNumber
    RESTART WITH 100;
GO

-- Next value will now be 100
SELECT NEXT VALUE FOR Seq_InvoiceNumber AS RestartedNum;
GO