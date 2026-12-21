USE BankFundsTransfer;

DROP PROCEDURE IF EXISTS TransferWithFee;

DELIMITER $$

CREATE PROCEDURE TransferWithFee()
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Failed - Full Rollback' AS Message;
    END;

    START TRANSACTION;

    -- Debit sender
    UPDATE Accounts
    SET balance = balance - 500
    WHERE account_id = 101
      AND status = 'ACTIVE'
      AND balance >= 500;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sender account invalid or insufficient balance';
    END IF;

    -- Credit receiver
    UPDATE Accounts
    SET balance = balance + 500
    WHERE account_id = 102
      AND status = 'ACTIVE';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Receiver account invalid or inactive';
    END IF;

    -- Record transfer
    INSERT INTO Transactions
    (from_account, to_account, amount, transaction_type)
    VALUES
    (101, 102, 500, 'TRANSFER');

    SELECT 'Transfer successful' AS Message;

    -- Create savepoint
    SAVEPOINT FeeSavepoint;

    -- Attempt fee posting
    INSERT INTO Fees (account_id, fee_amount)
    VALUES (101, 50);

    -- Deliberately generate an error
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Fee posting failed intentionally';

    -- Rollback only fee operation
    ROLLBACK TO SAVEPOINT FeeSavepoint;

    COMMIT;

END $$

DELIMITER ;

DROP PROCEDURE IF EXISTS TransferWithFee;

DELIMITER $$

CREATE PROCEDURE TransferWithFee()
BEGIN

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Full transaction rolled back' AS Message;
    END;

    START TRANSACTION;

    -- Debit sender
    UPDATE Accounts
    SET balance = balance - 500
    WHERE account_id = 101
      AND status = 'ACTIVE'
      AND balance >= 500;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid sender or insufficient balance';
    END IF;

    -- Credit receiver
    UPDATE Accounts
    SET balance = balance + 500
    WHERE account_id = 102
      AND status = 'ACTIVE';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid receiver';
    END IF;

    -- Record transfer
    INSERT INTO Transactions
    (from_account, to_account, amount, transaction_type)
    VALUES
    (101, 102, 500, 'TRANSFER');

    -- Savepoint
    SAVEPOINT FeeSavepoint;

    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            ROLLBACK TO SAVEPOINT FeeSavepoint;
            SELECT 'Fee posting failed - Fee rolled back' AS Message;
        END;

        INSERT INTO Fees (account_id, fee_amount)
        VALUES (101, 50);

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Intentional fee failure';
    END;

    -- Retain successful transfer
    COMMIT;

    SELECT 'Transfer committed successfully' AS Message;

END $$

DELIMITER ;

CALL TransferWithFee();

SELECT * FROM Accounts;

SELECT * FROM Transactions;

SELECT * FROM Fees;

