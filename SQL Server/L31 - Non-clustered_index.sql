CREATE TABLE tblOrder
(
    Id INT,
    CustomerId INT,
    ProductId Varchar(100),
    ProductName VARCHAR(50)
)
GO
-- syntax : 
-- CREATE [UNIQUE] [CLUSTERED/ NON-CLUSTERED] INDEX <INDEX NAME>
-- ON <TABLE NAME> (<COLUMN LIST>)

DECLARE @i int = 0
WHILE @i < 300
BEGIN
    SET @i = @i + 1
    IF(@i < 50)
    Begin
        INSERT INTO tblOrder VALUES (@i, 1, 'Product - 10120', 'Laptop')
    END
    ELSE IF(@i < 100)
    Begin
        INSERT INTO tblOrder VALUES (@i, 3, 'Product - 1020', 'Mobile')
    End
    Else if(@i < 150)
    Begin
        INSERT INTO tblOrder VALUES (@i, 2, 'Product - 101', 'Desktop')
    End
    Else if(@i < 200)
    Begin
        INSERT INTO tblOrder VALUES (@i, 3, 'Product - 707', 'Pendrive')
    End
    Else if(@i < 250)
    Begin
        INSERT INTO tblOrder VALUES (@i, 2, 'Product - 999', 'HD')
    End
    Else if(@i < 300)
    Begin
        INSERT INTO tblOrder VALUES (@i, 1, 'Product - 100', 'Tablet')
    End
END

SELECT * FROM tblOrder WHERE ProductId = 'Product - 101';

CREATE NONCLUSTERED INDEX IX_tblOrder_ProductId
ON dbo.tblOrder (ProductId)
INCLUDE ([Id],[CustomerId],[ProductName])
GO

SELECT * FROM tblOrde WHERE ProductId = 'Product - 101';

SELECT * FROM tblOrder WHERE CustomerId = 3 and ProductName = 'Pendrive';

-- composite Non-Clustered Index
CREATE NONCLUSTERED INDEX IX_tblOrder_CustomerId_ProductName 
ON tblOrder(CustomerId ASC, ProductName DESC)
INCLUDE ([Id],[ProductId]);

