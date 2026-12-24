SELECT b.branch_id,
       b.branch_name,
       MAX(l.loan_amount) AS highest_loan
FROM Branches b
INNER JOIN Loans l
ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) > (
    SELECT AVG(branch_max_loan)
    FROM (
        SELECT MAX(loan_amount) AS branch_max_loan
        FROM Loans
        GROUP BY branch_id
    ) AS branch_maximums
);

