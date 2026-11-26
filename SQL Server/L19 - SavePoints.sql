USE CompanyDB;
GO

-- 0. Setup: Create a Warehouse Inventory table
IF OBJECT_ID('WarehouseInventory', 'U') IS NOT NULL DROP TABLE WarehouseInventory;
GO

CREATE TABLE WarehouseInventory (
    ItemID INT PRIMARY KEY,
    ItemName VARCHAR(50),
    Stock INT -- Stock cannot drop below zero
);
GO

-- Insert initial inventory
INSERT INTO WarehouseInventory (ItemID, ItemName, Stock) VALUES 
(1, 'Laptop', 10),
(2, 'Mouse', 15),
(3, 'Keyboard', 30);
GO

-- ==========================================
-- DEMO: Using Savepoints for Partial Rollbacks
-- ==========================================
BEGIN TRANSACTION;

-- Step 1: Successfully process an order for Laptops
UPDATE WarehouseInventory 
SET Stock = Stock - 2 
WHERE ItemID = 1;
PRINT 'Step 1: Ordered 2 Laptops successfully. (Stock is now 8)';

-- ------------------------------------------
-- CREATE A SAVEPOINT HERE
-- ------------------------------------------
SAVE TRANSACTION BeforeMiceOrder;
PRINT '--> Savepoint "BeforeMiceOrder" created.';

-- Step 2: Attempt to process an order for 50 Mice (which exceeds available stock of 15)
UPDATE WarehouseInventory 
SET Stock = Stock - 50 
WHERE ItemID = 2;
PRINT 'Step 2: Attempted to order 50 Mice.';

-- Check if stock went negative (violating our check constraint / business rule)
IF EXISTS (SELECT 1 FROM WarehouseInventory WHERE ItemID = 2 AND Stock < 0)
    BEGIN
        PRINT '❌ Error: Not enough Mouse stock! Rolling back ONLY to "BeforeMiceOrder"...';
        
        -- Roll back to the savepoint (this undoes Step 2, but KEEPS Step 1's Laptop change!)
        ROLLBACK TRANSACTION BeforeMiceOrder;
        PRINT '--> Rollback to savepoint complete. Mouse stock restored to 15.';
    END
ELSE
    BEGIN
        COMMIT TRANSACTION;
    END

-- Step 3: Process an alternative, valid order for Keyboards instead
UPDATE WarehouseInventory 
SET Stock = Stock - 5 
WHERE ItemID = 3;
PRINT 'Step 3: Ordered 5 Keyboards successfully as an alternative action. (Stock is now 25)';

-- Finally, commit the entire outer transaction
COMMIT TRANSACTION;
PRINT 'Main transaction committed successfully.';
GO

-- ==========================================
-- VERIFY FINAL RESULTS
-- ==========================================
-- Notice: Laptops changed (-2), Mice are unchanged (rolled back via savepoint), Keyboards changed (-5)
SELECT * FROM WarehouseInventory;
GO