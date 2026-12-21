CREATE DATABASE InsuranceDB;

USE InsuranceDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    dob DATE,
    city VARCHAR(50)
);

CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100)
);

CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30),
    customer_id INT,
    agent_id INT,
    product_name VARCHAR(50),
    start_date DATE,
    expiry_date DATE,
    premium DECIMAL(10,2),
    status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    claim_date DATE,
    claim_amount DECIMAL(10,2),
    settlement_amount DECIMAL(10,2),
    claim_status VARCHAR(30),
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

INSERT INTO customers VALUES
(1, 'Arun', '1995-05-12', 'Chennai'),
(2, 'Priya', '1988-08-20', 'Coimbatore'),
(3, 'Karthik', '2000-03-15', 'Madurai'),
(4, 'Divya', '1975-11-10', 'Salem'),
(5, 'Rahul', '1992-06-25', 'Chennai');

INSERT INTO agents VALUES
(1, 'Ramesh'),
(2, 'Suresh'),
(3, 'Kavitha'),
(4, 'Meena'),
(5, 'Vijay');

INSERT INTO policies VALUES
(1, 'POL1001', 1, 1, 'Life', '2025-01-10', '2027-01-10', 15000, 'Active'),
(2, 'POL1002', 1, 2, 'Health', '2025-03-15', '2026-12-30', 12000, 'Active'),
(3, 'POL1003', 2, 1, 'Vehicle', '2025-06-01', '2027-06-01', 8000, 'Active'),
(4, 'POL1004', 2, 3, 'Life', '2024-12-01', '2026-12-25', 18000, 'Active'),
(5, 'POL1005', 3, 4, 'Health', '2025-07-10', '2027-07-10', 10000, 'Active'),
(6, 'POL1006', 4, 2, 'Vehicle', '2025-02-20', '2026-12-22', 7000, 'Expired'),
(7, 'POL1007', 5, 5, 'Life', '2025-09-01', '2027-09-01', 20000, 'Active'),
(8, 'POL1008', 3, 3, 'Vehicle', '2025-11-01', '2027-11-01', 9000, 'Active'),
(9, 'POL1009', 4, 4, 'Health', '2025-04-01', '2027-04-01', 11000, 'Active'),
(10, 'POL1010', 5, 1, 'Life', '2025-10-01', '2027-10-01', 16000, 'Active');

INSERT INTO claims VALUES
(1, 1, '2025-05-10', 50000, 45000, 'Settled'),
(2, 2, '2025-08-15', 30000, 25000, 'Settled'),
(3, 3, '2025-09-20', 20000, 15000, 'Settled'),
(4, 5, '2025-10-12', 40000, 0, 'Pending'),
(5, 7, '2025-11-05', 60000, 55000, 'Settled'),
(6, 8, '2025-12-01', 15000, 10000, 'Settled');

SHOW TABLES;

SELECT * FROM customers;
SELECT * FROM agents;
SELECT * FROM policies;
SELECT * FROM claims;

