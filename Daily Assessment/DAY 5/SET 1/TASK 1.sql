CREATE DATABASE LogisticsDB;

USE LogisticsDB;

CREATE TABLE Hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(100)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    supervisor_id INT,
    FOREIGN KEY (supervisor_id)
    REFERENCES Employees(employee_id)
);

CREATE TABLE Shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT,
    carrier_id INT,
    origin_hub_id INT,
    destination_hub_id INT,
    shipping_cost DECIMAL(10,2),
    shipment_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    FOREIGN KEY (carrier_id)
    REFERENCES Carriers(carrier_id),

    FOREIGN KEY (origin_hub_id)
    REFERENCES Hubs(hub_id),

    FOREIGN KEY (destination_hub_id)
    REFERENCES Hubs(hub_id)
);

CREATE TABLE Delivery_Events (
    event_id INT PRIMARY KEY,
    shipment_id INT,
    event_date DATE,
    event_status VARCHAR(100),
    description VARCHAR(255),

    FOREIGN KEY (shipment_id)
    REFERENCES Shipments(shipment_id)
);

INSERT INTO Hubs VALUES
(1, 'Chennai Hub', 'Chennai'),
(2, 'Coimbatore Hub', 'Coimbatore'),
(3, 'Bangalore Hub', 'Bangalore'),
(4, 'Madurai Hub', 'Madurai');

INSERT INTO Carriers VALUES
(1, 'BlueDart'),
(2, 'DTDC'),
(3, 'Delhivery'),
(4, 'Professional Couriers');

INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'Chennai'),
(2, 'Priya Sharma', 'Coimbatore'),
(3, 'Rahul Kumar', 'Bangalore'),
(4, 'Sneha Raj', 'Madurai');

INSERT INTO Employees VALUES
(1, 'Ramesh', NULL),
(2, 'Suresh', NULL),
(3, 'Karthik', 1),
(4, 'Divya', 1),
(5, 'Priya', 2),
(6, 'Arun', 2);

INSERT INTO Shipments VALUES
(101, 1, 1, 1, 2, 500.00, '2026-12-01', '2026-12-04', '2026-12-08'),
(102, 1, 2, 1, 3, 700.00, '2026-12-02', '2026-12-05', '2026-12-06'),
(103, 1, 3, 1, 4, 900.00, '2026-12-03', '2026-12-06', '2026-12-10'),
(104, 1, 1, 2, 1, 650.00, '2026-12-04', '2026-12-07', '2026-12-07'),

(105, 2, 2, 2, 3, 450.00, '2026-12-05', '2026-12-08', '2026-12-09'),
(106, 2, 3, 3, 1, 800.00, '2026-12-06', '2026-12-09', '2026-12-13'),

(107, 3, 1, 3, 2, 600.00, '2026-12-07', '2026-12-10', '2026-12-14'),
(108, 3, 2, 1, 2, 550.00, '2026-12-08', '2026-12-11', '2026-12-11'),

(109, 4, 3, 2, 3, 750.00, '2026-12-09', '2026-12-12', '2026-12-17'),
(110, 4, 1, 1, 3, 400.00, '2026-12-10', '2026-12-13', '2026-12-13'),

(111, 2, 2, 3, 4, 850.00, '2026-12-11', '2026-12-14', '2026-12-16'),
(112, 3, 3, 2, 1, 950.00, '2026-12-12', '2026-12-15', '2026-12-20');


INSERT INTO Delivery_Events VALUES
(1, 101, '2026-12-01', 'Picked Up', 'Shipment collected'),
(2, 101, '2026-12-03', 'In Transit', 'Shipment moving to destination'),
(3, 101, '2026-12-08', 'Delivered', 'Shipment delivered late'),

(4, 102, '2026-12-02', 'Picked Up', 'Shipment collected'),
(5, 102, '2026-12-06', 'Delivered', 'Shipment delivered'),

(6, 103, '2026-12-03', 'Picked Up', 'Shipment collected'),
(7, 103, '2026-12-10', 'Delivered', 'Shipment delivered late'),

(8, 104, '2026-12-04', 'Picked Up', 'Shipment collected'),
(9, 104, '2026-12-07', 'Delivered', 'Shipment delivered on time'),

(10, 105, '2026-12-05', 'Picked Up', 'Shipment collected'),
(11, 105, '2026-12-09', 'Delivered', 'Shipment delivered'),

(12, 106, '2026-12-06', 'Picked Up', 'Shipment collected'),
(13, 106, '2026-12-13', 'Delivered', 'Shipment delivered late'),

(14, 107, '2026-12-07', 'Picked Up', 'Shipment collected'),
(15, 107, '2026-12-14', 'Delivered', 'Shipment delivered late'),

(16, 108, '2026-12-08', 'Picked Up', 'Shipment collected'),
(17, 108, '2026-12-11', 'Delivered', 'Shipment delivered on time'),

(18, 109, '2026-12-09', 'Picked Up', 'Shipment collected'),
(19, 109, '2026-12-17', 'Delivered', 'Shipment delivered late'),

(20, 110, '2026-12-10', 'Picked Up', 'Shipment collected'),
(21, 110, '2026-12-13', 'Delivered', 'Shipment delivered on time');

SELECT * FROM Hubs;
SELECT * FROM Carriers;
SELECT * FROM Customers;
SELECT * FROM Employees;
SELECT * FROM Shipments;
SELECT * FROM Delivery_Events;


SELECT 'Hubs' AS Table_Name, COUNT(*) AS Total FROM Hubs
UNION ALL
SELECT 'Carriers', COUNT(*) FROM Carriers
UNION ALL
SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL
SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL
SELECT 'Shipments', COUNT(*) FROM Shipments
UNION ALL
SELECT 'Delivery_Events', COUNT(*) FROM Delivery_Events;