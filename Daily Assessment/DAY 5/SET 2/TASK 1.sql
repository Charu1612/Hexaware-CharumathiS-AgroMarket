CREATE DATABASE BankLoanDB;

USE BankLoanDB;

SHOW DATABASES;

SELECT DATABASE();

CREATE TABLE Branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    loan_amount DECIMAL(12,2),
    interest_rate DECIMAL(5,2),
    loan_date DATE,
    loan_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT,
    repayment_date DATE,
    amount_paid DECIMAL(12,2),
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);

CREATE TABLE Guarantors (
    guarantor_id INT PRIMARY KEY,
    loan_id INT,
    customer_id INT,
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Branches VALUES
(1, 'Chennai Main Branch', 'Chennai'),
(2, 'Coimbatore Branch', 'Coimbatore'),
(3, 'Bangalore Branch', 'Bangalore'),
(4, 'Madurai Branch', 'Madurai'),
(5, 'Salem Branch', 'Salem');

INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'Chennai'),
(2, 'Priya Sharma', 'Coimbatore'),
(3, 'Rahul Kumar', 'Bangalore'),
(4, 'Sneha Raj', 'Madurai'),
(5, 'Karthik S', 'Chennai'),
(6, 'Divya M', 'Coimbatore'),
(7, 'Vijay R', 'Salem');

INSERT INTO Loans VALUES
(101, 1, 1, 500000, 8.5, '2025-01-10', 'Active'),
(102, 1, 2, 300000, 9.0, '2025-03-15', 'Active'),
(103, 2, 1, 700000, 8.0, '2025-02-20', 'Active'),
(104, 2, 2, 400000, 9.5, '2025-04-12', 'Active'),
(105, 3, 3, 600000, 8.5, '2025-01-25', 'Active'),
(106, 4, 3, 250000, 10.0, '2025-05-10', 'Active'),
(107, 5, 1, 800000, 7.5, '2025-06-05', 'Active'),
(108, 6, 2, 350000, 9.0, '2025-07-15', 'Active'),
(109, 3, 1, 450000, 8.0, '2025-08-20', 'Active');

INSERT INTO Repayments VALUES
(1, 101, '2026-10-01', 15000),
(2, 101, '2026-11-01', 15000),
(3, 101, '2026-12-01', 15000),

(4, 102, '2026-10-05', 10000),
(5, 102, '2026-11-05', 10000),

(6, 103, '2026-08-10', 20000),
(7, 103, '2026-09-10', 20000),

(8, 104, '2026-10-12', 12000),
(9, 104, '2026-11-12', 12000),

(10, 105, '2026-12-05', 18000),
(11, 105, '2026-12-15', 18000),

(12, 106, '2026-09-10', 8000),
(13, 106, '2026-10-10', 8000),

(14, 107, '2026-07-05', 25000),
(15, 107, '2026-08-05', 25000),

(16, 108, '2026-12-10', 9000),
(17, 109, '2026-08-20', 11000);

INSERT INTO Guarantors VALUES
(1, 101, 2),
(2, 102, 3),
(3, 103, 1),
(4, 104, 5),
(5, 105, 4),
(6, 106, 1),
(7, 107, 2),
(8, 108, 3),
(9, 109, 6);

SELECT * FROM Branches;
SELECT * FROM Customers;
SELECT * FROM Loans;
SELECT * FROM Repayments;
SELECT * FROM Guarantors;

SELECT 'Branches' AS Table_Name, COUNT(*) AS Total FROM Branches
UNION ALL
SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL
SELECT 'Loans', COUNT(*) FROM Loans
UNION ALL
SELECT 'Repayments', COUNT(*) FROM Repayments
UNION ALL
SELECT 'Guarantors', COUNT(*) FROM Guarantors;

