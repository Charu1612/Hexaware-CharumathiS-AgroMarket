USE BankFundsTransfer;

CREATE TABLE AccountStatement (
    statement_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(30),
    amount DECIMAL(12,2),
    balance_after DECIMAL(12,2),
    transaction_date DATE
);

INSERT INTO AccountStatement
(account_id, transaction_type, amount, balance_after, transaction_date)
VALUES
(101, 'DEPOSIT', 5000, 15000, '2026-12-01'),
(101, 'WITHDRAWAL', 2000, 13000, '2026-12-05'),
(101, 'TRANSFER', 3000, 10000, '2026-12-10'),
(101, 'DEPOSIT', 4000, 14000, '2026-12-15'),

(102, 'DEPOSIT', 2000, 7000, '2026-12-02'),
(102, 'WITHDRAWAL', 1000, 6000, '2026-12-08'),
(102, 'TRANSFER', 500, 6500, '2026-12-12');

SELECT * FROM AccountStatement;

WITH MonthlyStatement AS
(
    SELECT
        statement_id,
        account_id,
        transaction_type,
        amount,
        balance_after,
        transaction_date,

        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, statement_id
        ) AS row_num,

        LAG(balance_after) OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, statement_id
        ) AS previous_balance

    FROM AccountStatement

    WHERE transaction_date >= '2026-12-01'
      AND transaction_date < '2027-01-01'
)

SELECT
    account_id,
    row_num,
    transaction_type,
    amount,
    previous_balance,
    balance_after AS current_balance,
    transaction_date

FROM MonthlyStatement ORDER BY account_id, row_num;


