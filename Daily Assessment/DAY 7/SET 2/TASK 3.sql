SELECT
    c.customer_id,
    c.customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Loans l
    WHERE l.customer_id = c.customer_id
);

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM Loans l
    INNER JOIN Repayments r
    ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
    AND r.repayment_date >= CURDATE() - INTERVAL 60 DAY
    AND r.repayment_date <= CURDATE()
);

SELECT
    c.customer_id,
    c.customer_name,
    l.loan_id,
    l.loan_amount
FROM Customers c
INNER JOIN Loans l
ON c.customer_id = l.customer_id
WHERE NOT EXISTS (
    SELECT 1
    FROM Repayments r
    WHERE r.loan_id = l.loan_id
    AND r.repayment_date >= CURDATE() - INTERVAL 60 DAY
    AND r.repayment_date <= CURDATE()
);