SELECT
    c.customer_id,
    c.customer_name,
    SUM(r.quantity_returned) AS Total_Returned
FROM Customer c
JOIN ReturnDetails r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(r.quantity_returned) > (
    SELECT AVG(Customer_Returns)
    FROM (
        SELECT
            SUM(quantity_returned) AS Customer_Returns
        FROM ReturnDetails
        GROUP BY customer_id
    ) AS ReturnSummary
);

SELECT
    p.product_id,
    p.product_name,
    (
        SELECT SUM(f.refund_amount)
        FROM ReturnDetails r
        JOIN Refund f
        ON r.return_id = f.return_id
        WHERE r.product_id = p.product_id
    ) AS Total_Refund
FROM Product p
WHERE (
    SELECT COALESCE(SUM(f.refund_amount), 0)
    FROM ReturnDetails r
    JOIN Refund f
    ON r.return_id = f.return_id
    WHERE r.product_id = p.product_id
) > (
    SELECT AVG(Product_Refund)
    FROM (
        SELECT
            SUM(f2.refund_amount) AS Product_Refund
        FROM ReturnDetails r2
        JOIN Refund f2
        ON r2.return_id = f2.return_id
        GROUP BY r2.product_id
    ) AS ProductSummary
);


