SELECT
    customer_id,
    UPPER(customer_name) AS customer_name
FROM customers;

SELECT
    customer_id,
    CONCAT(customer_name, ' - ', city) AS customer_details
FROM customers;

SELECT
    order_id,
    order_date,
    DATEDIFF(CURDATE(), order_date) AS days_since_order
FROM orders;

SELECT
    order_id,
    FORMAT(SUM(quantity * unit_price), 2) AS formatted_revenue
FROM order_items
GROUP BY order_id;

SELECT
    product_name,
    ROUND(price, 0) AS rounded_price
FROM products;











