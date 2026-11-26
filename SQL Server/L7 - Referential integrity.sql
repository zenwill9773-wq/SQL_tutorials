USE CompanyDB;
GO

-- Cleanup existing test tables if they exist
IF OBJECT_ID('Products_SetDefault', 'U') IS NOT NULL DROP TABLE Products_SetDefault;
IF OBJECT_ID('Products_SetNull', 'U') IS NOT NULL DROP TABLE Products_SetNull;
IF OBJECT_ID('Products_Cascade', 'U') IS NOT NULL DROP TABLE Products_Cascade;
IF OBJECT_ID('Products_NoAction', 'U') IS NOT NULL DROP TABLE Products_NoAction;
IF OBJECT_ID('Categories', 'U') IS NOT NULL DROP TABLE Categories;
GO

-- ==========================================
-- 1. Create Parent Table
-- ==========================================
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);
GO

-- Insert initial categories (including ID 0 for the default fallback)
INSERT INTO Categories (CategoryID, CategoryName) VALUES 
(0, 'Unassigned'),
(1, 'Electronics'),
(2, 'Furniture');
GO

-- ==========================================
-- 2. Handler 1: NO ACTION (Default)
-- ==========================================
CREATE TABLE Products_NoAction (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    CategoryID INT,
    CONSTRAINT FK_Prod_NoAction FOREIGN KEY (CategoryID) 
    REFERENCES Categories(CategoryID)
    ON DELETE NO ACTION -- Optional to specify explicitly, it's the default
);
GO

INSERT INTO Products_NoAction VALUES (1, 'Phone', 1);
-- INSERT INTO Products_NoAction VALUES (2, 'Tablet', 4);

SELECT * FROM Products_NoAction;

-- TEST: Trying to delete Category 1 will FAIL because child records exist
DELETE FROM Categories WHERE CategoryID = 1; 

UPDATE Categories SET
CategoryID = 4
WHERE CategoryID = 1;
-- Error: The DELETE statement conflicted with the REFERENCE constraint...
GO

-- ==========================================
-- 3. Handler 2: CASCADE
-- ==========================================
CREATE TABLE Products_Cascade (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    CategoryID INT,
    CONSTRAINT FK_Prod_Cascade FOREIGN KEY (CategoryID) 
    REFERENCES Categories(CategoryID)
    ON DELETE CASCADE 
    ON UPDATE CASCADE
);
GO

INSERT INTO Products_Cascade VALUES (1, 'Laptop', 1);

-- TEST: Updating Category 1 will automatically update the child product
UPDATE Categories SET
CategoryID = 3
where CategoryID = 1;
SELECT * FROM Categories;

-- TEST: Deleting Category 1 will automatically DELETE the child product
DELETE FROM Categories WHERE CategoryID = 3;

SELECT * FROM Products_Cascade; -- Result: Empty (Laptop was cascaded-deleted)
GO

-- ==========================================
-- 4. Handler 3: SET NULL
-- ==========================================
-- Re-insert Category 1 for testing
INSERT INTO Categories (CategoryID, CategoryName) VALUES (1, 'Electronics');
GO

CREATE TABLE Products_SetNull (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    CategoryID INT NULL, -- Must allow NULLs for this handler
    CONSTRAINT FK_Prod_SetNull FOREIGN KEY (CategoryID) 
    REFERENCES Categories(CategoryID)
    ON DELETE SET NULL 
    ON UPDATE SET NULL
);
GO
 
INSERT INTO Products_SetNull VALUES (1, 'Tablet', 1);

SELECT * FROM Categories;
-- TEST: Deleting Category 1 will set CategoryID to NULL in the child table
DELETE FROM Categories WHERE CategoryID = 1;

SELECT * FROM Products_SetNull; -- Result: CategoryID is now NULL
GO

-- ==========================================
-- 5. Handler 4: SET DEFAULT
-- ==========================================
-- Re-insert Category 1 for testing
INSERT INTO Categories (CategoryID, CategoryName) VALUES (1, 'Electronics');
GO

CREATE TABLE Products_SetDefault (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    CategoryID INT DEFAULT 0, -- Must have a default value defined
    CONSTRAINT FK_Prod_SetDefault FOREIGN KEY (CategoryID) 
    REFERENCES Categories(CategoryID)
    ON DELETE SET DEFAULT 
    ON UPDATE SET DEFAULT
);
GO

INSERT INTO Products_SetDefault VALUES (1, 'Smartwatch', 1);

-- TEST: Deleting Category 1 will reset CategoryID to its DEFAULT value (0)
DELETE FROM Categories WHERE CategoryID = 1;

SELECT * FROM Products_SetDefault; -- Result: CategoryID is now 0 ('Unassigned')
GO