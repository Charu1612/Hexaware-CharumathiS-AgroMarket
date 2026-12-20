USE BankBranchDB;

INSERT INTO Customer (customer_name, address)
VALUES
('Arun', 'Chennai'),
('Priya', 'Coimbatore'),
('Kumar', 'Madurai'),
('Divya', 'Trichy');

SELECT * FROM Customer;

INSERT INTO Branch (branch_name, branch_address)
VALUES
('Chennai Branch', 'Anna Nagar, Chennai'),
('Coimbatore Branch', 'Gandhipuram, Coimbatore');

INSERT INTO Relationship_Manager
(manager_name, branch_id)
VALUES
('Ravi', 1),
('Karthik', 2);

SELECT * FROM Account_Type;

INSERT INTO Account
(account_number, account_type_id, branch_id,
 balance, opened_date)
VALUES
(100001, 1, 1, 25000, '2026-07-15'),
(100002, 2, 2, 40000, '2026-08-10'),
(100003, 1, 1, 15000, '2026-09-05'),
(100004, 2, 2, 50000, '2026-10-15');

INSERT INTO Account_Holder
(customer_id, account_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

INSERT INTO Account_Transaction
(account_id, transaction_details, transaction_date)
VALUES
(1, 'Cash Deposit', '2026-07-16 10:30:00'),
(2, 'Online Transfer', '2026-08-11 11:00:00'),
(3, 'ATM Withdrawal', '2026-09-06 14:00:00'),
(4, 'Cheque Deposit', '2026-10-16 09:30:00');

UPDATE Account
SET balance = 30000
WHERE account_number = 100001;

SELECT * FROM Account
WHERE account_number = 100001;

DELETE FROM Customer
WHERE customer_id = 4;

SELECT * FROM Customer;

SELECT * FROM Account
WHERE balance > 20000;

SELECT * FROM Account
WHERE balance > 20000
AND branch_id = 1;

SELECT * FROM Account
WHERE branch_id = 1
OR branch_id = 2;

SELECT * FROM Account
WHERE account_type_id IN (1, 2);

SELECT * FROM Account
WHERE balance BETWEEN 20000 AND 50000;

SELECT
    c.customer_name,
    a.account_number,
    a.balance,
    a.opened_date
FROM Customer c
JOIN Account_Holder ah
    ON c.customer_id = ah.customer_id
JOIN Account a
    ON ah.account_id = a.account_id
WHERE a.opened_date BETWEEN '2026-07-01' AND '2026-09-30'
AND a.balance > 20000;












