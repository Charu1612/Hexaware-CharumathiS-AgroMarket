USE BankFundsTransfer;

SELECT account_id, account_holder, balance
FROM Accounts
WHERE account_id IN (101, 102);

DROP PROCEDURE IF EXISTS FailedTransfer;

DELIMITER $$

CREATE PROCEDURE FailedTransfer()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction Failed - Rollback Successful' AS Message;
    END;

    START TRANSACTION;

    UPDATE Accounts
    SET balance = balance - 1000
    WHERE account_id = 101;

    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Intentional failure after debit';

    UPDATE Accounts
    SET balance = balance + 1000
    WHERE account_id = 102;

    COMMIT;
END $$

DELIMITER ;

CALL FailedTransfer();

SELECT account_id, account_holder, balance
FROM Accounts
WHERE account_id IN (101, 102);