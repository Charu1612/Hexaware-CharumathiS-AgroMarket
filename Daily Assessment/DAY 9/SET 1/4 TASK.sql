-- Create database

CREATE DATABASE RetailOrderDB;
GO

USE RetailOrderDB;
GO

-- Create product table 

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2),
    Stock INT,
    Supplier VARCHAR(100)
);

-- Create Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100)
);


-- Create Customers table first

SELECT DB_NAME() AS CurrentDatabase;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100)
);

-- Create Orders table

GO
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Status VARCHAR(30),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);
GO


SELECT * FROM Customers;
SELECT * FROM Orders;

-- Insert Customers

INSERT INTO Customers VALUES
(1, 'Ravi', 'ravi@gmail.com'),
(2, 'Priya', 'priya@gmail.com'),
(3, 'Arun', 'arun@gmail.com');

-- Insert Products
INSERT INTO Products VALUES
(101, 'Laptop', 40000, 50000, 10, 'Dell'),
(102, 'Mouse', 300, 500, 5, 'HP'),
(103, 'Keyboard', 500, 800, 3, 'Logitech'),
(104, 'Monitor', 8000, 10000, 15, 'Samsung'),
(105, 'Printer', 5000, 6500, 2, 'Canon');

-- Insert Orders
INSERT INTO Orders (CustomerID, OrderDate, Status)
VALUES
(1, DATEADD(DAY, -5, GETDATE()), 'Pending'),
(2, DATEADD(DAY, -2, GETDATE()), 'Pending'),
(3, GETDATE(), 'Completed');


SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO

INSERT INTO OrderDetails
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 101, 1, 50000),
(1, 102, 2, 500),
(2, 103, 1, 800),
(3, 104, 1, 10000);

SELECT * FROM OrderDetails;

-- Task 1 – Create Views (SQL Server)

-- Create vw_order_summary

CREATE VIEW vw_order_summary
AS
SELECT
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    o.Status,
    p.ProductName,
    od.Quantity,
    od.UnitPrice,
    (od.Quantity * od.UnitPrice) AS TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID;
GO

SELECT * FROM vw_order_summary;

-- Create vw_low_stock
CREATE VIEW vw_low_stock
AS
SELECT
    ProductID,
    ProductName,
    Stock
FROM Products
WHERE Stock < 5;
GO

SELECT * FROM vw_low_stock;

-- Create Updatable View with WITH CHECK OPTION
CREATE VIEW vw_available_products
AS
SELECT
    ProductID,
    ProductName,
    Stock
FROM Products
WHERE Stock > 0
WITH CHECK OPTION;
GO

SELECT * FROM vw_available_products;

INSERT INTO vw_available_products
VALUES (106, 'Webcam', 8);

-- Update a record through the view
UPDATE vw_available_products
SET Stock = 12
WHERE ProductID = 106;

-- Test WITH CHECK OPTION
UPDATE vw_available_products
SET Stock = 0
WHERE ProductID = 106;

-- reject the last UPDATE because Stock = 0 does not satisfy the view condition Stock>0

-- Task 2 – Stored Procedure (usp_PlaceOrder)
CREATE PROCEDURE usp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderNumber INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @Stock INT;
        DECLARE @Price DECIMAL(10,2);

        SELECT
            @Stock = Stock,
            @Price = SellingPrice
        FROM Products WITH (UPDLOCK, HOLDLOCK)
        WHERE ProductID = @ProductID;

        IF @Stock IS NULL
            THROW 50001, 'Product not found', 1;

        IF @Quantity <= 0
            THROW 50002, 'Invalid quantity', 1;

        IF @Stock < @Quantity
            THROW 50003, 'Insufficient stock', 1;

        INSERT INTO Orders
        (CustomerID, OrderDate, Status)
        VALUES
        (@CustomerID, GETDATE(), 'Pending');

        SET @OrderNumber = SCOPE_IDENTITY();

        INSERT INTO OrderDetails
        (OrderID, ProductID, Quantity, UnitPrice)
        VALUES
        (@OrderNumber, @ProductID, @Quantity, @Price);

        UPDATE Products
        SET Stock = Stock - @Quantity
        WHERE ProductID = @ProductID;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH
END;
GO

DECLARE @NewOrder INT;

EXEC usp_PlaceOrder
    @CustomerID = 1,
    @ProductID = 101,
    @Quantity = 2,
    @OrderNumber = @NewOrder OUTPUT;

SELECT @NewOrder AS GeneratedOrderNumber;

SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM Products;

-- Task 3 – Functions
CREATE FUNCTION fn_OrderTotalWithTax
(
    @OrderID INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);

    SELECT @Total =
        SUM(Quantity * UnitPrice) * 1.18
    FROM OrderDetails
    WHERE OrderID = @OrderID;

    RETURN ISNULL(@Total, 0);
END;
GO

SELECT
    OrderID,
    dbo.fn_OrderTotalWithTax(OrderID) AS TotalWithTax
FROM Orders;

-- Inline Table-Valued Function – Customer Orders
CREATE FUNCTION fn_CustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        OrderID,
        CustomerID,
        OrderDate,
        Status
    FROM Orders
    WHERE CustomerID = @CustomerID
);
GO

SELECT *
FROM dbo.fn_CustomerOrders(1);

-- Task 4 – Cursors
CREATE TABLE FollowUp (
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    FollowUpDate DATE,
    Remarks VARCHAR(200),

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
GO

IF CURSOR_STATUS('global', 'order_cursor') >= 0
    CLOSE GLOBAL order_cursor;

IF CURSOR_STATUS('global', 'order_cursor') >= -1
    DEALLOCATE GLOBAL order_cursor;
GO




CREATE OR ALTER PROCEDURE usp_PendingOrderFollowUp
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @OrderID INT;

    DECLARE order_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT OrderID
        FROM Orders
        WHERE Status = 'Pending'
        AND OrderDate < DATEADD(DAY, -3, GETDATE());

    BEGIN TRY

        OPEN order_cursor;

        FETCH NEXT FROM order_cursor INTO @OrderID;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            INSERT INTO FollowUp
            (OrderID, FollowUpDate, Remarks)
            VALUES
            (@OrderID, GETDATE(),
             'Follow up required for pending order');

            FETCH NEXT FROM order_cursor INTO @OrderID;
        END;

        CLOSE order_cursor;
        DEALLOCATE order_cursor;

    END TRY

    BEGIN CATCH

        IF CURSOR_STATUS('local', 'order_cursor') >= 0
            CLOSE order_cursor;

        IF CURSOR_STATUS('local', 'order_cursor') >= -1
            DEALLOCATE order_cursor;

        THROW;

    END CATCH
END;
GO


EXEC usp_PendingOrderFollowUp;

SELECT * FROM FollowUp;

