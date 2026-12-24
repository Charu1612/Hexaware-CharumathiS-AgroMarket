CREATE DATABASE RetailReturnsDB;

USE RetailReturnsDB;

CREATE TABLE Store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(50),
    region VARCHAR(50)
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT,
    store_id INT,
    FOREIGN KEY (manager_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (store_id) REFERENCES Store(store_id)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE ReturnDetails (
    return_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    store_id INT,
    employee_id INT,
    quantity_sold INT,
    quantity_returned INT,
    return_date DATE,
    return_reason VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (store_id) REFERENCES Store(store_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

CREATE TABLE Refund (
    refund_id INT PRIMARY KEY,
    return_id INT,
    refund_amount DECIMAL(10,2),
    refund_date DATE,
    FOREIGN KEY (return_id) REFERENCES ReturnDetails(return_id)
);

INSERT INTO Store VALUES
(1, 'Chennai Central', 'South'),
(2, 'Coimbatore Mall', 'South'),
(3, 'Bangalore City', 'South'),
(4, 'Mumbai Plaza', 'West'),
(5, 'Pune Market', 'West');

INSERT INTO Customer VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Coimbatore'),
(3, 'Karthik', 'Bangalore'),
(4, 'Divya', 'Mumbai'),
(5, 'Rahul', 'Pune'),
(6, 'Sneha', 'Chennai'),
(7, 'Vijay', 'Coimbatore');

INSERT INTO Employee VALUES
(101, 'Ramesh', NULL, 1),
(102, 'Suresh', 101, 1),
(103, 'Meena', 101, 2),
(104, 'Kavitha', NULL, 3),
(105, 'Arun Kumar', 104, 3),
(106, 'Priya S', NULL, 4),
(107, 'Manoj', 106, 5);

INSERT INTO Product VALUES
(201, 'Laptop', 'Electronics', 50000),
(202, 'Mobile', 'Electronics', 20000),
(203, 'Headphones', 'Accessories', 2000),
(204, 'Shoes', 'Fashion', 3000),
(205, 'Watch', 'Accessories', 5000),
(206, 'Keyboard', 'Electronics', 1500);

INSERT INTO ReturnDetails VALUES
(301, 1, 201, 1, 102, 100, 15, '2026-12-01', 'Defective'),
(302, 2, 202, 2, 103, 80, 12, '2026-12-02', 'Damaged'),
(303, 3, 203, 3, 105, 100, 5, '2026-12-03', 'Wrong Item'),
(304, 4, 204, 4, 106, 50, 8, '2026-12-04', 'Size Issue'),
(305, 5, 205, 5, 107, 60, 10, '2026-12-05', 'Defective'),
(306, 6, 206, 1, 102, 100, 20, '2026-12-06', 'Damaged'),
(307, 7, 201, 2, 103, 90, 5, '2026-12-07', 'Wrong Item'),
(308, 1, 202, 3, 105, 70, 15, '2026-12-08', 'Defective'),
(309, 2, 203, 4, 106, 40, 4, '2026-12-09', 'Damaged'),
(310, 3, 204, 5, 107, 100, 25, '2026-12-10', 'Size Issue');

INSERT INTO Refund VALUES
(401, 301, 75000, '2026-12-02'),
(402, 302, 24000, '2026-12-03'),
(403, 303, 10000, '2026-12-04'),
(404, 305, 50000, '2026-12-06'),
(405, 306, 30000, '2026-12-07'),
(406, 308, 300000, '2026-12-09'),
(407, 309, 8000, '2026-12-10'),
(408, 310, 75000, '2026-12-11');




SELECT
    p.product_id,
    p.product_name,
    SUM(r.quantity_sold) AS Total_Sold,
    SUM(r.quantity_returned) AS Total_Returned,
    CAST(
        SUM(r.quantity_returned) * 100.0 /
        NULLIF(SUM(r.quantity_sold), 0)
        AS DECIMAL(10,2)
    ) AS Return_Rate
FROM Product p
JOIN ReturnDetails r
ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(r.quantity_returned) * 100.0 /
       NULLIF(SUM(r.quantity_sold), 0) > 10;


SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM Customer c
JOIN ReturnDetails r
ON c.customer_id = r.customer_id
LEFT JOIN Refund f
ON r.return_id = f.return_id
WHERE f.refund_id IS NULL;

SELECT TOP 1 WITH TIES
    s.store_id,
    s.store_name,
    SUM(f.refund_amount) AS Total_Refund
FROM Store s
JOIN ReturnDetails r
ON s.store_id = r.store_id
JOIN Refund f
ON r.return_id = f.return_id
GROUP BY s.store_id, s.store_name
ORDER BY SUM(f.refund_amount) DESC;

SELECT
    e.employee_id,
    e.employee_name,
    m.employee_name AS Manager_Name
FROM Employee e
LEFT JOIN Employee m
ON e.manager_id = m.employee_id;

SELECT
    p.product_name,
    SUM(r.quantity_returned) AS Total_Returned
FROM Product p
JOIN ReturnDetails r
ON p.product_id = r.product_id
GROUP BY p.product_name;


SELECT
    c.customer_id,
    c.customer_name,
    SUM(r.quantity_returned) AS Total_Returned
FROM Customer c
JOIN ReturnDetails r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(r.quantity_returned) > 10;

SELECT
    s.store_name,
    COALESCE(SUM(f.refund_amount), 0) AS Total_Refund
FROM Store s
LEFT JOIN ReturnDetails r
ON s.store_id = r.store_id
LEFT JOIN Refund f
ON r.return_id = f.return_id
GROUP BY s.store_name;

SELECT
    p.product_id,
    p.product_name
FROM Product p
WHERE NOT EXISTS (
    SELECT 1
    FROM ReturnDetails r
    WHERE r.product_id = p.product_id
);

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT r.store_id) AS Store_Count
FROM Customer c
JOIN ReturnDetails r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT r.store_id) > 1;

SELECT TOP 1 WITH TIES
    s.store_id,
    s.store_name,
    SUM(r.quantity_returned) AS Total_Returned
FROM Store s
JOIN ReturnDetails r
ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name
ORDER BY SUM(r.quantity_returned) DESC;







