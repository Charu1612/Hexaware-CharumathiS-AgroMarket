SELECT
    invoice_id,
    CONCAT('INV-', LPAD(invoice_id, 4, '0')) AS invoice_number,
    UPPER(status) AS invoice_status
FROM invoices;

SELECT
    invoice_id,
    invoice_date,
    due_date,
    DATEDIFF(CURDATE(), due_date) AS days_difference,
    CASE
        WHEN CURDATE() > due_date THEN 'Overdue'
        WHEN CURDATE() = due_date THEN 'Due Today'
        ELSE 'Not Due'
    END AS due_status
FROM invoices;

SELECT
    CONCAT('INV-', LPAD(invoice_id, 4, '0')) AS invoice_number,
    CONCAT('Rs. ', FORMAT(amount, 2)) AS invoice_amount,
    DATE_FORMAT(invoice_date, '%d-%m-%Y') AS invoice_date,
    DATE_FORMAT(due_date, '%d-%m-%Y') AS due_date,
    CASE
        WHEN CURDATE() > due_date THEN 'Overdue'
        WHEN CURDATE() = due_date THEN 'Due Today'
        ELSE 'Not Due'
    END AS due_status
FROM invoices;

