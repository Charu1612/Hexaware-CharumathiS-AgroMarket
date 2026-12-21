CREATE DATABASE BankFundsTransfer;

USE BankFundsTransfer;

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50),
    balance DECIMAL(12,2),
    status VARCHAR(20)
);

CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    from_account INT,
    to_account INT,
    amount DECIMAL(12,2),
    transaction_type VARCHAR(30),
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Fees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    fee_amount DECIMAL(10,2),
    fee_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Accounts VALUES
(101, 'Arun', 10000.00, 'ACTIVE'),
(102, 'Priya', 5000.00, 'ACTIVE'),
(103, 'Kumar', 3000.00, 'INACTIVE'),
(104, 'Divya', 8000.00, 'ACTIVE');

SELECT * FROM Accounts;

USE BankFundsTransfer;

DELIMITER //

CREATE PROCEDURE TransferMoney()
BEGIN
    DECLARE sender_balance DECIMAL(12,2);
    DECLARE sender_status VARCHAR(20);
    DECLARE receiver_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Failed - Rollback Done' AS Message;
    END;

    START TRANSACTION;

    SELECT balance, status
    INTO sender_balance, sender_status
    FROM Accounts
    WHERE account_id = 101
    FOR UPDATE;

    SELECT status
    INTO receiver_status
    FROM Accounts
    WHERE account_id = 102
    FOR UPDATE;

    IF sender_status <> 'ACTIVE'
       OR receiver_status <> 'ACTIVE' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is inactive';

    END IF;

    IF sender_balance < 2000 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';

    END IF;

    UPDATE Accounts
    SET balance = balance - 2000
    WHERE account_id = 101;

    UPDATE Accounts
    SET balance = balance + 2000
    WHERE account_id = 102;

    INSERT INTO Transactions
    (from_account, to_account, amount, transaction_type)
    VALUES
    (101, 102, 2000, 'TRANSFER');

    COMMIT;

    SELECT 'Transfer Successful' AS Message;

END //

DELIMITER ;

CALL TransferMoney();

SHOW PROCEDURE STATUS
WHERE Db = 'BankFundsTransfer';

USE BankFundsTransfer;

DROP PROCEDURE IF EXISTS TransferMoney;

DELIMITER $$

CREATE PROCEDURE TransferMoney()
BEGIN
    DECLARE sender_balance DECIMAL(12,2);
    DECLARE sender_status VARCHAR(20);
    DECLARE receiver_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Failed - Rollback Done' AS Message;
    END;

    START TRANSACTION;

    SELECT balance, status
    INTO sender_balance, sender_status
    FROM Accounts
    WHERE account_id = 101
    FOR UPDATE;

    SELECT status
    INTO receiver_status
    FROM Accounts
    WHERE account_id = 102
    FOR UPDATE;

    IF sender_status <> 'ACTIVE'
       OR receiver_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is inactive';
    END IF;

    IF sender_balance < 2000 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;

    UPDATE Accounts
    SET balance = balance - 2000
    WHERE account_id = 101;

    UPDATE Accounts
    SET balance = balance + 2000
    WHERE account_id = 102;

    INSERT INTO Transactions
    (from_account, to_account, amount, transaction_type)
    VALUES
    (101, 102, 2000, 'TRANSFER');

    COMMIT;

    SELECT 'Transfer Successful' AS Message;

END $$

DELIMITER ;

CALL TransferMoney();

SELECT * FROM Accounts;

SELECT * FROM Transactions;

