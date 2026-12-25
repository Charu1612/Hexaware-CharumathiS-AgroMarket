CREATE DATABASE BankDB;
GO

USE BankDB;
GO

-- Accounts table
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50),
    account_type VARCHAR(20),
    balance DECIMAL(12,2)
);

-- Account Transaction table
CREATE TABLE account_transaction (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(12,2),
    transaction_date DATETIME DEFAULT GETDATE()
);

-- Audit table
CREATE TABLE account_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    transaction_id INT,
    account_id INT,
    action_type VARCHAR(20),
    old_amount DECIMAL(12,2),
    new_amount DECIMAL(12,2),
    changed_at DATETIME DEFAULT GETDATE()
);

-- Insert accounts
INSERT INTO accounts VALUES
(101, 'Ravi', 'Savings', 10000),
(102, 'Priya', 'Savings', 15000),
(103, 'Rajesh', 'Savings', 20000),
(104, 'Sneha', 'Savings', 12000),
(105, 'Kiran', 'Savings', 8000);

-- Insert transactions
INSERT INTO account_transaction
(transaction_id, account_id, transaction_type, amount)
VALUES
(1, 101, 'Deposit', 2000),
(2, 102, 'Withdrawal', 1000),
(3, 103, 'Deposit', 5000),
(4, 104, 'Withdrawal', 2000),
(5, 105, 'Deposit', 3000);

-- Display tables
SELECT * FROM accounts;

SELECT * FROM account_transaction;

SELECT * FROM account_audit;

-- AFTER INSERT/UPDATE/DELETE trigger
CREATE OR ALTER TRIGGER trg_transaction_audit
ON account_transaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO account_audit
    (transaction_id, account_id, operation, old_amount, new_amount)

    SELECT
        COALESCE(i.transaction_id, d.transaction_id),
        COALESCE(i.account_id, d.account_id),
        CASE
            WHEN d.transaction_id IS NULL THEN 'INSERT'
            WHEN i.transaction_id IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        d.amount,
        i.amount
    FROM inserted i
    FULL OUTER JOIN deleted d
        ON i.transaction_id = d.transaction_id;
END;
GO

-- task 2 INSTEAD OF UPDATE trigger on accounts view

CREATE OR ALTER VIEW vw_accounts AS
SELECT account_id, account_holder, account_type, balance
FROM accounts;
GO

CREATE OR ALTER TRIGGER trg_balance_guard
ON vw_accounts
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE account_type = 'Savings'
          AND balance < 0
    )
    BEGIN
        THROW 50001, 'Savings account balance cannot be negative.', 1;
    END;

    UPDATE a
    SET a.balance = i.balance,
        a.account_holder = i.account_holder,
        a.account_type = i.account_type
    FROM accounts a
    JOIN inserted i
        ON a.account_id = i.account_id;
END;
GO

-- task 3 Test batch update of five accounts
UPDATE vw_accounts
SET balance = CASE account_id
    WHEN 101 THEN 11000
    WHEN 102 THEN 16000
    WHEN 103 THEN -500
    WHEN 104 THEN 13000
    WHEN 105 THEN 19000
END
WHERE account_id IN (101,102,103,104,105);
GO

SELECT * FROM accounts;

-- task 4 Nested and recursive triggers
EXEC sp_configure 'nested triggers', 1;
RECONFIGURE;
GO

ALTER DATABASE BankDB
SET RECURSIVE_TRIGGERS ON;
GO

CREATE OR ALTER TRIGGER trg_prevent_recursion
ON account_transaction
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    PRINT 'Update trigger executed';
END;
GO


ALTER DATABASE BankDB
SET RECURSIVE_TRIGGERS OFF;
GO