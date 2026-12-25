CREATE DATABASE RetailDB;
GO

USE RetailDB;
GO

CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    cost DECIMAL(10,2),
    price DECIMAL(10,2)
);

CREATE TABLE price_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_by VARCHAR(100),
    changed_at DATETIME
);

CREATE TABLE rejected_price_attempts (
    reject_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    attempted_price DECIMAL(10,2),
    rejected_by VARCHAR(100),
    rejected_at DATETIME,
    reason VARCHAR(200)
);
GO

INSERT INTO product_price
VALUES
(101, 'Laptop', 30000, 35000),
(102, 'Mobile', 10000, 15000),
(103, 'Keyboard', 500, 800),
(104, 'Mouse', 200, 350),
(105, 'Monitor', 8000, 10000);
GO

SELECT * FROM product_price;

-- Task 1: Create AFTER UPDATE trigger

CREATE OR ALTER TRIGGER trg_price_update
ON product_price
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO price_audit
    (product_id, old_price, new_price, changed_by, changed_at)

    SELECT
        d.product_id,
        d.price,
        i.price,
        SYSTEM_USER,
        GETDATE()
    FROM deleted d
    INNER JOIN inserted i
    ON d.product_id = i.product_id
    WHERE d.price <> i.price;
END;
GO

UPDATE product_price
SET price = 36000
WHERE product_id = 101;

SELECT * FROM price_audit;

-- Create INSTEAD OF UPDATE trigger
CREATE OR ALTER TRIGGER trg_check_price
ON product_price
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Log rejected prices
    INSERT INTO rejected_price_attempts
    (product_id, attempted_price, rejected_by, rejected_at, reason)

    SELECT
        i.product_id,
        i.price,
        SYSTEM_USER,
        GETDATE(),
        'Price below cost'
    FROM inserted i
    INNER JOIN product_price p
    ON p.product_id = i.product_id
    WHERE i.price < p.cost;

    -- Update only valid prices
    UPDATE p
    SET
        p.product_name = i.product_name,
        p.cost = i.cost,
        p.price = i.price
    FROM product_price p
    INNER JOIN inserted i
    ON p.product_id = i.product_id
    WHERE i.price >= p.cost;
END;
GO

UPDATE product_price
SET price = 25000
WHERE product_id = 101;

SELECT * FROM rejected_price_attempts;
SELECT * FROM product_price;

-- Task 3: Test single-row and multi-row updates

-- Single-row update
UPDATE product_price
SET price = 37000
WHERE product_id = 101;

SELECT * FROM product_price;
SELECT * FROM price_audit;

-- Multi-row update

UPDATE product_price
SET price = price + 500
WHERE product_id IN (102, 103, 104);

SELECT * FROM product_price;
SELECT * FROM price_audit;

