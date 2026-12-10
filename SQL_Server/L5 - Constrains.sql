USE CompanyDB;
GO
-- Drop tables if they already exist
IF OBJECT_ID('StaffMembers', 'U') IS NOT NULL DROP TABLE StaffMembers;
IF OBJECT_ID('DepartmentsMaster', 'U') IS NOT NULL DROP TABLE DepartmentsMaster;
GO
-- 1. The NOT NULL Constraint
CREATE TABLE DepartmentsMaster (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL -- Cannot be left blank/null
);
GO

-- This will FAIL because DeptName is NULL:
INSERT INTO DepartmentsMaster (DeptID, DeptName) VALUES (1, NULL);
INSERT INTO DepartmentsMaster (DeptID) VALUES (1);

-- 2. The UNIQUE Constraint
CREATE TABLE StaffMembers (
    StaffID INT IDENTITY(1,1),
    Email VARCHAR(100) UNIQUE -- Every email must be distinct
);
GO

-- Test UNIQUE constraint:
INSERT INTO StaffMembers (Email) VALUES ('alice@company.com');
-- This second insert will FAIL because the email already exists:
-- INSERT INTO StaffMembers (Email) VALUES ('alice@company.com');

SELECT * FROM StaffMembers;
GO

-- 3. The PRIMARY KEY Constraint
-- Recreating StaffMembers with a proper Primary Key and other constraints
DROP TABLE StaffMembers;
GO

CREATE TABLE StaffMembers (
    StaffID INT PRIMARY KEY,              -- Primary Key (Unique & Not Null)
    FirstName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE             -- Unique Constraint
);
GO

INSERT INTO StaffMembers (StaffID,FirstName,Email) VALUES (1,'Alice','alice@company.com');

INSERT INTO StaffMembers (StaffID,FirstName,Email) VALUES (1,'Bob','Bob@company.com');

INSERT INTO StaffMembers (FirstName,Email) VALUES ('Bob','Bob@company.com');


-- 4. The FOREIGN KEY Constraint
-- Recreate DepartmentsMaster first
IF OBJECT_ID('StaffMembers', 'U') IS NOT NULL DROP TABLE StaffMembers;
IF OBJECT_ID('DepartmentsMaster', 'U') IS NOT NULL DROP TABLE DepartmentsMaster;

CREATE TABLE DepartmentsMaster (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

CREATE TABLE StaffMembers (
    StaffID INT PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL,
    DeptID INT,
    -- Foreign Key referencing DepartmentsMaster(DeptID)
    CONSTRAINT FK_Staff_Department FOREIGN KEY (DeptID) 
    REFERENCES DepartmentsMaster(DeptID)
);
GO

-- Insert valid department
INSERT INTO DepartmentsMaster (DeptID, DeptName) VALUES (10, 'IT');

-- This works because DeptID 10 exists:
INSERT INTO StaffMembers (StaffID, FullName, DeptID) VALUES (1, 'John Doe', 10);

-- This will FAIL because DeptID 99 does not exist in DepartmentsMaster:
INSERT INTO StaffMembers (StaffID, FullName, DeptID) VALUES (2, 'Jane Smith', 99);
GO

-- 5. The CHECK Constraint
IF OBJECT_ID('ProductsInventory', 'U') IS NOT NULL DROP TABLE ProductsInventory;
CREATE TABLE ProductsInventory (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT,
    -- Check constraint: Price must be greater than zero, Stock cannot be negative
    CONSTRAINT CK_Price_Positive CHECK (Price > 0),
    CONSTRAINT CK_Stock_NonNegative CHECK (Stock >= 0)
);
GO

-- This works:
INSERT INTO ProductsInventory (ProductID, ProductName, Price, Stock) 
VALUES (1, 'Notebook', 4.99, 50);

-- This will FAIL because Price is not greater than 0:
INSERT INTO ProductsInventory (ProductID, ProductName, Price, Stock) 
VALUES (2, 'Bad Item', -5.00, 10);
GO

-- 6. The DEFAULT Constraint
IF OBJECT_ID('CustomerOrders', 'U') IS NOT NULL DROP TABLE CustomerOrders;
CREATE TABLE CustomerOrders (
    OrderID INT PRIMARY KEY,
    ItemName VARCHAR(50),
    Quantity INT DEFAULT 1,                -- Defaults to 1 if omitted
    OrderDate DATETIME DEFAULT GETDATE()   -- Defaults to current date/time
);
GO

-- Insert an order without specifying Quantity or OrderDate
INSERT INTO CustomerOrders (OrderID, ItemName) 
VALUES (101, 'Coffee Mug');

-- Verify that Quantity = 1 and OrderDate populated automatically
SELECT * FROM CustomerOrders;
GO