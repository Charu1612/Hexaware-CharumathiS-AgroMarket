USE BankBranchDB;

CREATE TABLE Test_Accounts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    balance DECIMAL(10,2)
);

INSERT INTO Test_Accounts (customer_name, balance)
VALUES
('Arun', 25000),
('Priya', 40000),
('Kumar', 15000);

SELECT * FROM Test_Accounts;

DELETE FROM Test_Accounts
WHERE id = 2;

SELECT * FROM Test_Accounts;

INSERT INTO Test_Accounts (customer_name, balance)
VALUES ('Divya', 30000);

SELECT * FROM Test_Accounts;


START TRANSACTION;

DELETE FROM Test_Accounts;

SELECT * FROM Test_Accounts;

ROLLBACK;

SELECT * FROM Test_Accounts;


TRUNCATE TABLE Test_Accounts;

SELECT * FROM Test_Accounts;

INSERT INTO Test_Accounts (customer_name, balance)
VALUES ('Ravi', 50000);

SELECT * FROM Test_Accounts;

DROP TABLE Test_Accounts;

SHOW TABLES;



