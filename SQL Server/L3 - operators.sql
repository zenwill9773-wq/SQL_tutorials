USE CompanyDB;
GO

-- Recreate Products table if it already exists
IF OBJECT_ID('Products', 'U') IS NOT NULL
    DROP TABLE Products;

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10, 2),
    Stock INT,
    Discontinued BIT
);
GO

INSERT INTO Products (ProductName, Category, Price, Stock, Discontinued) VALUES
('Laptop', 'Electronics', 1200.00, 15, 0),
('Mouse', 'Electronics', 25.00, 150, 0),
('Desk', 'Furniture', 300.00, 8, 0),
('Chair', 'Furniture', 150.00, 25, 1),
('Pen', 'Stationery', 2.50, 500, 0);
GO

-- Calculate total inventory value (Price * Stock) and apply a 10% discount
SELECT 
    ProductName,
    Price,
    Stock,
    (Price * Stock) AS TotalValue,              -- Multiplication
    (Price * 0.90) AS DiscountedPrice,          -- Multiplication with decimal
    (Stock % 10) AS StockRemainder              -- Modulus (remainder of division by 10)
FROM Products;
GO

-- Find products where the price is greater than $100
SELECT ProductName, Price
FROM Products
WHERE Price > 100.00;
GO

-- Find products that are NOT in the 'Electronics' category
SELECT ProductName, Category
FROM Products
WHERE Category <> 'Electronics'; -- You can also use !=
GO

-- AND: Both conditions must be true
SELECT ProductName, Category, Price
FROM Products
WHERE Category = 'Electronics' AND Price < 500.00;
GO

-- OR: At least one condition must be true
SELECT ProductName, Category, Price, Stock
FROM Products
WHERE Category = 'Furniture' OR Stock > 100;
GO

-- NOT: Reverses the boolean result
SELECT ProductName, Discontinued
FROM Products
WHERE NOT (Discontinued = 1);
GO  

-- Special Operators
-- A. BETWEEN: Checks if a value falls within a range (inclusive)
SELECT ProductName, Price
FROM Products
WHERE Price BETWEEN 10.00 AND 200.00;
GO

-- B. IN: Checks if a value matches any value in a specified list
SELECT ProductName, Category
FROM Products
WHERE Category IN ('Electronics', 'Stationery');
GO

-- C. LIKE: Searches for patterns using wildcard characters (% and _)
-- Find products starting with the letter 'L'
SELECT ProductName
FROM Products
WHERE ProductName LIKE 'L%';
GO

-- D. IS NULL / IS NOT NULL: Checks for missing (NULL) values
SELECT ProductName, Price
FROM Products
WHERE Price IS NOT NULL;
GO