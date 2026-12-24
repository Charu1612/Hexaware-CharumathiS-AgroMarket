CREATE DATABASE RetailSales;

USE RetailSales;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    payment_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SHOW TABLES;

INSERT INTO customers (customer_name, email, city) VALUES
('Arun', 'arun@gmail.com', 'Chennai'),
('Priya', 'priya@gmail.com', 'Coimbatore'),
('Karthik', 'karthik@gmail.com', 'Chennai'),
('Divya', 'divya@gmail.com', 'Madurai'),
('Rahul', 'rahul@gmail.com', 'Coimbatore'),
('Sneha', 'sneha@gmail.com', 'Salem');

INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 50000),
('Mobile', 'Electronics', 20000),
('Headphones', 'Accessories', 3000),
('Keyboard', 'Accessories', 1500),
('Mouse', 'Accessories', 800),
('Smart Watch', 'Electronics', 5000);

INSERT INTO orders (customer_id, order_date, payment_status) VALUES
(1, '2026-12-01', 'Paid'),
(1, '2026-12-03', 'Paid'),
(1, '2026-12-05', 'Paid'),
(1, '2026-12-10', 'Paid'),
(2, '2026-12-02', 'Paid'),
(2, '2026-12-04', 'Pending'),
(3, '2026-12-05', 'Paid'),
(3, '2026-12-08', 'Unpaid'),
(4, '2026-12-10', 'Paid'),
(5, '2026-12-12', 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 50000),
(1, 3, 1, 3000),
(2, 2, 2, 20000),
(3, 4, 3, 1500),
(4, 5, 5, 800),
(5, 1, 1, 50000),
(6, 2, 1, 20000),
(7, 3, 2, 3000),
(8, 6, 1, 5000),
(9, 1, 1, 50000),
(10, 5, 2, 800);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

SELECT 
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

SELECT 
    c.city,
    ROUND(AVG(order_total), 2) AS average_basket_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN (
    SELECT 
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) oi ON o.order_id = oi.order_id
GROUP BY c.city;

SELECT 
    o.order_id,
    o.customer_id,
    o.order_date,
    o.payment_status
FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.payment_status IS NULL
GROUP BY o.order_id, o.customer_id, o.order_date, o.payment_status;

SELECT 
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT 
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0 /
        (SELECT SUM(quantity * unit_price) FROM order_items),
        2
    ) AS revenue_percentage
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category;

SELECT 
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS daily_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY daily_sales DESC
LIMIT 1;



