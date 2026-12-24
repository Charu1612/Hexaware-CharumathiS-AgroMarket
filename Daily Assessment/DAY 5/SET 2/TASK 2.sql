CREATE DATABASE BankBranchDB;

USE BankBranchDB;

CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
);

CREATE TABLE Branch (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    branch_address VARCHAR(200) NOT NULL
);

CREATE TABLE Relationship_Manager (
    manager_id INT AUTO_INCREMENT PRIMARY KEY,
    manager_name VARCHAR(100) NOT NULL,
    branch_id INT NOT NULL,

    FOREIGN KEY (branch_id)
    REFERENCES Branch(branch_id)
);

CREATE TABLE Account_Type (
    account_type_id INT AUTO_INCREMENT PRIMARY KEY,
    account_type_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Account (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number BIGINT NOT NULL UNIQUE,
    account_type_id INT NOT NULL,
    branch_id INT NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    opened_date DATE NOT NULL,

    FOREIGN KEY (account_type_id)
    REFERENCES Account_Type(account_type_id),

    FOREIGN KEY (branch_id)
    REFERENCES Branch(branch_id),

    CHECK (account_type_id <> 1 OR balance >= 0)
);

CREATE TABLE Account_Holder (
    customer_id INT NOT NULL,
    account_id INT NOT NULL,

    PRIMARY KEY (customer_id, account_id),

    FOREIGN KEY (customer_id)
    REFERENCES Customer(customer_id)
    ON DELETE CASCADE,

    FOREIGN KEY (account_id)
    REFERENCES Account(account_id)
    ON DELETE CASCADE
);

CREATE TABLE Account_Transaction (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_details VARCHAR(200) NOT NULL,
    transaction_date DATETIME NOT NULL,

    FOREIGN KEY (account_id)
    REFERENCES Account(account_id)
);

INSERT INTO Account_Type (account_type_name)
VALUES
('Savings'),
('Current');

SELECT * FROM Account_Type;

SHOW TABLES;