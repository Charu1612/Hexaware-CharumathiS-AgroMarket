CREATE DATABASE TelecomDB;
USE TelecomDB;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    data_limit_gb DECIMAL(10,2)
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100),
    plan_id INT,
    circle VARCHAR(50),
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    call_id INT PRIMARY KEY,
    subscriber_id INT,
    duration_minutes INT,
    call_date DATE,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE usage_records (
    usage_id INT PRIMARY KEY,
    subscriber_id INT,
    data_used_gb DECIMAL(10,2),
    usage_date DATE,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT,
    invoice_date DATE,
    due_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(30),
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

INSERT INTO plans VALUES
(1, 'Basic', 5.00),
(2, 'Standard', 15.00),
(3, 'Premium', 30.00),
(4, 'Unlimited', 100.00);

INSERT INTO subscribers VALUES
(1, 'Arun', 1, 'Chennai'),
(2, 'Priya', 2, 'Coimbatore'),
(3, 'Karthik', 3, 'Chennai'),
(4, 'Divya', 1, 'Madurai'),
(5, 'Rahul', 2, 'Coimbatore'),
(6, 'Sneha', 4, 'Salem'),
(7, 'Vijay', 3, 'Chennai'),
(8, 'Meena', 2, 'Madurai'),
(9, 'Ravi', 1, 'Salem'),
(10, 'Anitha', 4, 'Coimbatore');

INSERT INTO call_records VALUES
(1, 1, 30, '2026-12-01'),
(2, 1, 45, '2026-12-02'),
(3, 2, 60, '2026-12-03'),
(4, 2, 25, '2026-12-04'),
(5, 3, 90, '2026-12-05'),
(6, 3, 40, '2026-12-06'),
(7, 4, 20, '2026-12-07'),
(8, 5, 50, '2026-12-08'),
(9, 6, 75, '2026-12-09'),
(10, 7, 35, '2026-12-10'),
(11, 8, 55, '2026-12-11'),
(12, 9, 15, '2026-12-12');

INSERT INTO usage_records VALUES
(1, 1, 6.50, '2026-12-01'),
(2, 1, 2.00, '2026-12-10'),
(3, 2, 8.00, '2026-12-02'),
(4, 2, 5.00, '2026-12-11'),
(5, 3, 20.00, '2026-12-03'),
(6, 3, 15.00, '2026-12-12'),
(7, 4, 3.00, '2026-12-04'),
(8, 5, 10.00, '2026-12-05'),
(9, 5, 8.00, '2026-12-13'),
(10, 6, 45.00, '2026-12-06'),
(11, 7, 12.00, '2026-12-07'),
(12, 7, 10.00, '2026-12-14'),
(13, 8, 7.00, '2026-12-08'),
(14, 9, 2.00, '2026-12-09');

INSERT INTO invoices VALUES
(1, 1, '2026-11-01', '2026-11-15', 500, 'Paid'),
(2, 2, '2026-11-02', '2026-11-16', 700, 'Unpaid'),
(3, 3, '2026-11-03', '2026-11-17', 1200, 'Paid'),
(4, 4, '2026-11-04', '2026-11-18', 500, 'Unpaid'),
(5, 5, '2026-11-05', '2026-11-19', 700, 'Paid'),
(6, 6, '2026-11-06', '2026-11-20', 1500, 'Unpaid'),
(7, 7, '2026-12-01', '2026-12-15', 1200, 'Paid'),
(8, 8, '2026-12-02', '2026-12-16', 700, 'Paid'),
(9, 9, '2026-12-03', '2026-12-17', 500, 'Unpaid'),
(10, 10, '2026-12-04', '2026-12-18', 1500, 'Paid');

SELECT
    p.plan_name,
    SUM(c.duration_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s ON p.plan_id = s.plan_id
JOIN call_records c ON s.subscriber_id = c.subscriber_id
GROUP BY p.plan_id, p.plan_name;

SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit_gb,
    SUM(u.data_used_gb) AS total_data_used
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN usage_records u ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name,
         p.plan_name, p.data_limit_gb
HAVING SUM(u.data_used_gb) > p.data_limit_gb;

SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS sales_month,
    SUM(amount) AS monthly_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY sales_month;

SELECT
    invoice_id,
    subscriber_id,
    due_date,
    amount,
    DATEDIFF(CURDATE(), due_date) AS overdue_days
FROM invoices
WHERE status <> 'Paid'
AND DATEDIFF(CURDATE(), due_date) > 15;

SELECT
    s.subscriber_id,
    s.subscriber_name
FROM subscribers s
LEFT JOIN usage_records u
ON s.subscriber_id = u.subscriber_id
WHERE u.usage_id IS NULL;

SELECT
    s.circle,
    ROUND(
        SUM(i.amount) / COUNT(DISTINCT s.subscriber_id), 2
    ) AS ARPU
FROM subscribers s
JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle;

SELECT
    p.plan_name,
    COUNT(s.subscriber_id) AS total_subscribers
FROM plans p
LEFT JOIN subscribers s ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_subscribers DESC;

SELECT
    s.subscriber_id,
    s.subscriber_name,
    SUM(u.data_used_gb) AS total_data_used
FROM subscribers s
JOIN usage_records u ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used DESC
LIMIT 10;

SHOW TABLES;

SELECT * FROM plans;
SELECT * FROM subscribers;
SELECT * FROM call_records;
SELECT * FROM usage_records;
SELECT * FROM invoices;

