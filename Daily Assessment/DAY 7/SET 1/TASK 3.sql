SELECT
    customer_id,
    customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Shipments s
    WHERE s.customer_id = c.customer_id
);

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM Customers c
INNER JOIN Shipments s
ON c.customer_id = s.customer_id;

SELECT
    shipment_id,
    shipping_cost
FROM Shipments
WHERE shipping_cost > (
    SELECT AVG(shipping_cost)
    FROM Shipments
);

SELECT
    s.shipment_id,
    s.shipping_cost
FROM Shipments s
CROSS JOIN (
    SELECT AVG(shipping_cost) AS average_cost
    FROM Shipments
) avg_table
WHERE s.shipping_cost > avg_table.average_cost;