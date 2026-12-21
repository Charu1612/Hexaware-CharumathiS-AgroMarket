
CREATE DATABASE RetailInventoryDB;
GO

USE RetailInventoryDB;
GO

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CategoryID INT,
    Stock INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20)
);

CREATE TABLE OrderLines (
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Sales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    SaleMonth DATE,
    SalesAmount DECIMAL(10,2),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


INSERT INTO Categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Furniture');

INSERT INTO Products VALUES
(101, 'Laptop', 1, 20, 50000),
(102, 'Mouse', 1, 5, 500),
(103, 'Keyboard', 1, 10, 1500),
(104, 'T-Shirt', 2, 50, 800),
(105, 'Jeans', 2, 15, 1200),
(106, 'Jacket', 2, 8, 2500),
(107, 'Chair', 3, 25, 3000),
(108, 'Table', 3, 10, 7000),
(109, 'Sofa', 3, 5, 20000);

INSERT INTO Sales (ProductID, SaleMonth, SalesAmount) VALUES
(101, '2026-01-01', 100000),
(101, '2026-02-01', 120000),
(101, '2026-03-01', 90000),
(102, '2026-01-01', 10000),
(102, '2026-02-01', 15000),
(102, '2026-03-01', 18000),
(103, '2026-01-01', 20000),
(103, '2026-02-01', 25000),
(103, '2026-03-01', 30000),
(104, '2026-01-01', 30000),
(104, '2026-02-01', 35000),
(104, '2026-03-01', 40000),
(105, '2026-01-01', 25000),
(105, '2026-02-01', 20000),
(105, '2026-03-01', 30000),
(106, '2026-01-01', 15000),
(106, '2026-02-01', 18000),
(106, '2026-03-01', 22000),
(107, '2026-01-01', 40000),
(107, '2026-02-01', 45000),
(107, '2026-03-01', 50000),
(108, '2026-01-01', 50000),
(108, '2026-02-01', 55000),
(108, '2026-03-01', 60000),
(109, '2026-01-01', 35000),
(109, '2026-02-01', 30000),
(109, '2026-03-01', 40000);


USE RetailInventoryDB;
GO

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @OrderID INT = 1001;
    DECLARE @ProductID INT = 101;
    DECLARE @Quantity INT = 25;
    DECLARE @Price DECIMAL(10,2);

    -- Check stock and reserve inventory
    UPDATE Products
    SET Stock = Stock - @Quantity
    WHERE ProductID = @ProductID
      AND Stock >= @Quantity;

    IF @@ROWCOUNT = 0
        THROW 50001, 'Insufficient stock!', 1;

    SELECT @Price = Price
    FROM Products
    WHERE ProductID = @ProductID;

    -- Insert order
    INSERT INTO Orders
    VALUES (
        @OrderID,
        'Charu',
        GETDATE(),
        @Price * @Quantity,
        'Reserved'
    );

    -- Insert order line
    INSERT INTO OrderLines
    (OrderID, ProductID, Quantity, UnitPrice)
    VALUES
    (@OrderID, @ProductID, @Quantity, @Price);

    COMMIT TRANSACTION;

    PRINT 'Order reserved successfully';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'Transaction rolled back';
    PRINT ERROR_MESSAGE();

END CATCH;
GO



SELECT * FROM Products
WHERE ProductID = 101;

SELECT * FROM Orders
WHERE OrderID = 1001;

SELECT * FROM OrderLines
WHERE OrderID = 1001;


--  task 2
SELECT
    ProductID,
    ProductName,
    CategoryID,
    Stock
FROM Products P
WHERE Stock < (
    SELECT AVG(CAST(P2.Stock AS DECIMAL(10,2)))
    FROM Products P2
    WHERE P2.CategoryID = P.CategoryID
);

-- task 3

WITH ProductSales AS (
    SELECT
        P.ProductID,
        P.ProductName,
        C.CategoryName,
        SUM(S.SalesAmount) AS TotalSales
    FROM Products P
    JOIN Categories C
        ON P.CategoryID = C.CategoryID
    JOIN Sales S
        ON P.ProductID = S.ProductID
    GROUP BY
        P.ProductID,
        P.ProductName,
        C.CategoryName
),
RankedProducts AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY CategoryName
            ORDER BY TotalSales DESC
        ) AS SalesRank
    FROM ProductSales
)
SELECT *
FROM RankedProducts
WHERE SalesRank <= 3
ORDER BY CategoryName, SalesRank;


-- task 4

SELECT
    P.ProductName,
    S.SaleMonth,
    S.SalesAmount,

    LAG(S.SalesAmount) OVER (
        PARTITION BY S.ProductID
        ORDER BY S.SaleMonth
    ) AS PreviousMonthSales,

    LEAD(S.SalesAmount) OVER (
        PARTITION BY S.ProductID
        ORDER BY S.SaleMonth
    ) AS NextMonthSales,

    S.SalesAmount -
    LAG(S.SalesAmount) OVER (
        PARTITION BY S.ProductID
        ORDER BY S.SaleMonth
    ) AS MonthlyChange

FROM Sales S
JOIN Products P
    ON S.ProductID = P.ProductID
ORDER BY P.ProductName, S.SaleMonth;




