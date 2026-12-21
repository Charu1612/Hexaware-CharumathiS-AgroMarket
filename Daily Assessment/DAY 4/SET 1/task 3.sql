SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(payment_status) AS payment_count
FROM orders;

SELECT AVG(quantity) AS average_quantity
FROM order_items;

SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_status) AS non_null_payments,
    COUNT(*) - COUNT(payment_status) AS null_payments
FROM orders;

SELECT
    COUNT(*) AS total_rows,
    COUNT(payment_status) AS non_null_payments,
    AVG(quantity) AS average_quantity
FROM orders
LEFT JOIN order_items USING(order_id);