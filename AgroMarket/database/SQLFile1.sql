CREATE DATABASE AgroMarketDB;
GO

USE AgroMarketDB;
GO

-- Verify the database
SELECT DB_NAME() AS CurrentDatabase;

-- Create the parent tables
USE AgroMarketDB;
GO

-- 1. Farm table
CREATE TABLE Farm
(
    FarmID INT IDENTITY(1,1) PRIMARY KEY,
    FarmName NVARCHAR(100),
    Region NVARCHAR(50),
    OwnerName NVARCHAR(100)
);
GO

-- 2. Buyer table
CREATE TABLE Buyer
(
    BuyerID INT IDENTITY(1,1) PRIMARY KEY,
    BusinessName NVARCHAR(100),
    ContactEmail NVARCHAR(100),
    City NVARCHAR(50)
);
GO

-- Create Produce table
CREATE TABLE Produce
(
    ProduceID INT IDENTITY(1,1) PRIMARY KEY,
    FarmID INT,
    CropName NVARCHAR(80),
    QuantityKg DECIMAL(10,2),
    PricePerKg DECIMAL(10,2),
    HarvestDate DATE,
    BestBeforeDate DATE,

    CONSTRAINT FK_Produce_Farm
        FOREIGN KEY (FarmID) REFERENCES Farm(FarmID),

    CONSTRAINT CK_Produce_Quantity
        CHECK (QuantityKg >= 0)
);
GO


-- Create Order table
CREATE TABLE [Order]
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    BuyerID INT,
    OrderDate DATE,
    Status NVARCHAR(20) DEFAULT 'Placed',
    TotalAmount DECIMAL(10,2),

    CONSTRAINT FK_Order_Buyer
        FOREIGN KEY (BuyerID) REFERENCES Buyer(BuyerID)
);
GO

-- CREATE TABLE OrderItem
CREATE TABLE OrderItem
(
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProduceID INT,
    QuantityKg DECIMAL(10,2),

    CONSTRAINT FK_OrderItem_Order
        FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),

    CONSTRAINT FK_OrderItem_Produce
        FOREIGN KEY (ProduceID) REFERENCES Produce(ProduceID),

    CONSTRAINT CK_OrderItem_Quantity
        CHECK (QuantityKg > 0)
);
GO

-- Create DeliveryRoute table
CREATE TABLE DeliveryRoute
(
    RouteID INT IDENTITY(1,1) PRIMARY KEY,
    FarmID INT,
    BuyerID INT,
    DistanceKm DECIMAL(8,2),
    EstimatedHours DECIMAL(5,2),

    CONSTRAINT FK_DeliveryRoute_Farm
        FOREIGN KEY (FarmID) REFERENCES Farm(FarmID),

    CONSTRAINT FK_DeliveryRoute_Buyer
        FOREIGN KEY (BuyerID) REFERENCES Buyer(BuyerID)
);
GO

-- Verify all six tables
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- Insert Farm records
USE AgroMarketDB;
GO

INSERT INTO Farm (FarmName, Region, OwnerName)
VALUES
('Green Valley Farm', 'Coimbatore', 'Ravi'),
('Sunrise Farm', 'Erode', 'Kumar'),
('Golden Harvest Farm', 'Salem', 'Arun'),
('Fresh Fields Farm', 'Tiruppur', 'Manoj'),
('Nature Farm', 'Pollachi', 'Suresh'),
('Organic Roots Farm', 'Madurai', 'Prakash'),
('Green Earth Farm', 'Trichy', 'Vijay'),
('River Side Farm', 'Thanjavur', 'Rajesh'),
('Happy Harvest Farm', 'Dindigul', 'Karthik'),
('Sunshine Organic Farm', 'Namakkal', 'Senthil');
GO

-- Insert Buyer records
INSERT INTO Buyer (BusinessName, ContactEmail, City)
VALUES
('Fresh Mart', 'freshmart@gmail.com', 'Coimbatore'),
('Daily Needs', 'dailyneeds@gmail.com', 'Erode'),
('Green Supermarket', 'greensupermarket@gmail.com', 'Salem'),
('City Vegetables', 'cityveg@gmail.com', 'Tiruppur'),
('Organic Store', 'organicstore@gmail.com', 'Pollachi'),
('Farm Direct', 'farmdirect@gmail.com', 'Madurai'),
('Nature Basket', 'naturebasket@gmail.com', 'Trichy'),
('Daily Fresh', 'dailyfresh@gmail.com', 'Thanjavur'),
('Super Vegetables', 'superveg@gmail.com', 'Dindigul'),
('Healthy Foods', 'healthyfoods@gmail.com', 'Namakkal');
GO

-- Insert Produce records
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg, HarvestDate, BestBeforeDate)
VALUES
(1, 'Tomato', 100, 25, '2026-12-20', '2026-12-29'),
(1, 'Onion', 200, 35, '2026-12-19', '2027-01-20'),
(2, 'Potato', 150, 30, '2026-12-18', '2027-01-25'),
(2, 'Carrot', 80, 40, '2026-12-21', '2026-12-28'),
(3, 'Cabbage', 120, 20, '2026-12-20', '2026-12-30'),
(3, 'Beans', 90, 45, '2026-12-21', '2026-12-29'),
(4, 'Brinjal', 110, 32, '2026-12-20', '2026-12-31'),
(4, 'Beetroot', 70, 38, '2026-12-19', '2027-01-05'),
(5, 'Spinach', 50, 25, '2026-12-25', '2026-12-28'),
(5, 'Cauliflower', 100, 35, '2026-12-22', '2027-01-02'),
(6, 'Pumpkin', 180, 22, '2026-12-18', '2027-02-01'),
(6, 'Cucumber', 90, 28, '2026-12-23', '2026-12-30'),
(7, 'Green Peas', 60, 50, '2026-12-22', '2026-12-31'),
(7, 'Radish', 75, 25, '2026-12-23', '2027-01-01'),
(8, 'Drumstick', 100, 45, '2026-12-21', '2027-01-10');
GO

-- Insert Order records
INSERT INTO [Order]
(BuyerID, OrderDate, TotalAmount)
VALUES
(1, '2026-12-24', 2500),
(2, '2026-12-24', 3000),
(3, '2026-12-24', 1800),
(4, '2026-12-24', 2200),
(5, '2026-12-25', 1500),
(6, '2026-12-25', 2800),
(7, '2026-12-25', 1900),
(8, '2026-12-25', 2400),
(9, '2026-12-25', 1700),
(10, '2026-12-25', 2600);
GO

-- Insert OrderItem records
;WITH NumberedRows AS
(
    SELECT TOP (200)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS RowNum
    FROM sys.all_objects a
    CROSS JOIN sys.all_objects b
)
INSERT INTO OrderItem (OrderID, ProduceID, QuantityKg)
SELECT
    ((RowNum - 1) % 10) + 1,
    ((RowNum - 1) % 15) + 1,
    ((RowNum - 1) % 10) + 1
FROM NumberedRows;
GO

-- Insert DeliveryRoute records
INSERT INTO DeliveryRoute
(FarmID, BuyerID, DistanceKm, EstimatedHours)
VALUES
(1, 1, 15.5, 0.75),
(2, 2, 22.0, 1.00),
(3, 3, 35.5, 1.50),
(4, 4, 18.0, 0.90),
(5, 5, 12.5, 0.60),
(6, 6, 45.0, 2.00),
(7, 7, 30.0, 1.25),
(8, 8, 55.0, 2.50),
(9, 9, 28.0, 1.20),
(10, 10, 40.0, 1.75);
GO

-- Verify all inserted records
SELECT 'Farm' AS TableName, COUNT(*) AS TotalRecords FROM Farm
UNION ALL
SELECT 'Buyer', COUNT(*) FROM Buyer
UNION ALL
SELECT 'Produce', COUNT(*) FROM Produce
UNION ALL
SELECT 'Order', COUNT(*) FROM [Order]
UNION ALL
SELECT 'OrderItem', COUNT(*) FROM OrderItem
UNION ALL
SELECT 'DeliveryRoute', COUNT(*) FROM DeliveryRoute;

-- Check which constraints exist
USE AgroMarketDB;
GO

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

-- Test CHECK constraints
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg, HarvestDate, BestBeforeDate)
VALUES
(1, 'Test Tomato', 50, 25, '2026-12-20', '2027-01-10');

-- Remove the test record:
DELETE FROM Produce WHERE CropName = 'Test Tomato';

-- Test B: Invalid quantity
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg, HarvestDate, BestBeforeDate)
VALUES
(1, 'Invalid Tomato', -10, 25, '2026-12-20', '2027-01-10');

INSERT INTO OrderItem (OrderID, ProduceID, QuantityKg)
VALUES (1, 1, 0);

-- Test DEFAULT constraint
Status NVARCHAR(20) DEFAULT 'Placed'

BEGIN TRANSACTION;

INSERT INTO [Order] (BuyerID, OrderDate, TotalAmount)
VALUES (1, GETDATE(), 1000);

SELECT TOP 1 OrderID, BuyerID, Status
FROM [Order]
ORDER BY OrderID DESC;

ROLLBACK TRANSACTION;

-- Test FOREIGN KEY constraints
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg, HarvestDate, BestBeforeDate)
VALUES
(1, 'Test Onion', 50, 30, '2026-12-20', '2027-01-15');

DELETE FROM Produce WHERE CropName = 'Test Onion';

-- Invalid foreign key
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg, HarvestDate, BestBeforeDate)
VALUES
(9999, 'Test Crop', 50, 30, '2026-12-20', '2027-01-15');

-- Test PRIMARY KEY uniqueness
SET IDENTITY_INSERT Farm ON;

BEGIN TRY
    INSERT INTO Farm (FarmID, FarmName, Region, OwnerName)
    VALUES (1, 'Duplicate Farm', 'Chennai', 'Test');

    PRINT 'ERROR: Duplicate primary key was accepted.';
END TRY
BEGIN CATCH
    PRINT 'SUCCESS: Duplicate primary key rejected.';
    PRINT ERROR_MESSAGE();
END CATCH;

SET IDENTITY_INSERT Farm OFF;

-- Verify final record counts
SELECT 'Farm' AS TableName, COUNT(*) AS TotalRecords FROM Farm
UNION ALL
SELECT 'Buyer', COUNT(*) FROM Buyer
UNION ALL
SELECT 'Produce', COUNT(*) FROM Produce
UNION ALL
SELECT 'Order', COUNT(*) FROM [Order]
UNION ALL
SELECT 'OrderItem', COUNT(*) FROM OrderItem
UNION ALL


SELECT 'DeliveryRoute', COUNT(*) FROM DeliveryRoute;