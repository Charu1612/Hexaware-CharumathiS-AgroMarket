SELECT
    customer_id,
    customer_name
FROM Customer
WHERE customer_id IN (
    SELECT customer_id
    FROM ReturnDetails
    WHERE store_id IN (1, 2, 3)
);

SELECT
    customer_id,
    customer_name
FROM Customer
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM ReturnDetails
);

INSERT INTO Refund
(refund_id, return_id, refund_amount, refund_date)
VALUES
(409, NULL, 5000, '2026-12-12');

SELECT
    return_id
FROM ReturnDetails
WHERE return_id NOT IN (
    SELECT return_id
    FROM Refund
);

