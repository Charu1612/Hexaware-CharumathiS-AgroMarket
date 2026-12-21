SELECT
    customer_id,
    customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Shipments
    GROUP BY customer_id
    HAVING COUNT(DISTINCT destination_hub_id) = (
        SELECT COUNT(*)
        FROM Hubs
    )
);

SELECT
    c.customer_id,
    c.customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Shipments s
    WHERE s.customer_id = c.customer_id
);

SELECT
    carrier_id,
    carrier_name
FROM Carriers
WHERE carrier_id IN (
    SELECT carrier_id
    FROM Shipments
    WHERE shipping_cost > ANY (
        SELECT shipping_cost
        FROM Shipments
        WHERE carrier_id = 2
    )
);

SELECT
    c.carrier_id,
    c.carrier_name
FROM Carriers c
WHERE EXISTS (
    SELECT 1
    FROM Shipments s
    WHERE s.carrier_id = c.carrier_id
)
AND (
    SELECT MIN(s.shipping_cost)
    FROM Shipments s
    WHERE s.carrier_id = c.carrier_id
) > ALL (
    SELECT shipping_cost
    FROM Shipments
    WHERE carrier_id = 2
);

SELECT
    c.carrier_id,
    c.carrier_name,
    AVG(
        DATEDIFF(
            s.actual_delivery_date,
            s.expected_delivery_date
        )
    ) AS average_delay
FROM Carriers c
INNER JOIN Shipments s
ON c.carrier_id = s.carrier_id
WHERE s.actual_delivery_date IS NOT NULL
GROUP BY c.carrier_id, c.carrier_name
HAVING AVG(
    DATEDIFF(
        s.actual_delivery_date,
        s.expected_delivery_date
    )
) > (
    SELECT AVG(
        DATEDIFF(
            actual_delivery_date,
            expected_delivery_date
        )
    )
    FROM Shipments
    WHERE actual_delivery_date IS NOT NULL
);

