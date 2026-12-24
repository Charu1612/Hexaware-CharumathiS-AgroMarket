SELECT
    c.customer_id,
    c.customer_name,
    SUM(l.loan_amount) AS total_loan_exposure
FROM Customers c
INNER JOIN Loans l
ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(l.loan_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(loan_amount) AS customer_total
        FROM Loans
        GROUP BY customer_id
    ) AS loan_summary
);

SELECT
    c.customer_id,
    c.customer_name,
    b.branch_name,
    SUM(l.loan_amount) AS total_loan_exposure
FROM Customers c
INNER JOIN Loans l
ON c.customer_id = l.customer_id
INNER JOIN Branches b
ON l.branch_id = b.branch_id
GROUP BY
    c.customer_id,
    c.customer_name,
    b.branch_id,
    b.branch_name
HAVING SUM(l.loan_amount) > (
    SELECT AVG(branch_loan_amount)
    FROM (
        SELECT SUM(l2.loan_amount) AS branch_loan_amount
        FROM Loans l2
        WHERE l2.branch_id = b.branch_id
        GROUP BY l2.customer_id
    ) AS branch_summary
);

