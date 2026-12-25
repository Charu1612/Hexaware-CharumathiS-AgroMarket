CREATE DATABASE InsuranceDB;
GO

USE InsuranceDB;
GO

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Address VARCHAR(200)
);

CREATE TABLE Agents (
    AgentID INT PRIMARY KEY,
    AgentName VARCHAR(100)
);

CREATE TABLE Policies (
    PolicyID INT PRIMARY KEY,
    CustomerID INT,
    AgentID INT,
    PolicyType VARCHAR(50),
    Premium DECIMAL(10,2),
    StartDate DATE,
    DueDate DATE,
    Status VARCHAR(30),
    SensitiveData VARCHAR(100),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (AgentID) REFERENCES Agents(AgentID)
);

CREATE TABLE Claims (
    ClaimID INT PRIMARY KEY,
    PolicyID INT,
    ClaimAmount DECIMAL(10,2),
    ClaimStatus VARCHAR(30),

    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID)
);

CREATE TABLE RenewalAudit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    OldPremium DECIMAL(10,2),
    NewPremium DECIMAL(10,2),
    RenewalDate DATE,
    Remarks VARCHAR(200),

    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID)
);

CREATE TABLE PolicyStatusLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    OldStatus VARCHAR(30),
    NewStatus VARCHAR(30),
    UpdatedDate DATE,
    Remarks VARCHAR(200),

    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID)
);

INSERT INTO Customers VALUES
(1, 'Ravi', 'ravi@gmail.com', '9876543210', 'Chennai'),
(2, 'Priya', 'priya@gmail.com', '9876543211', 'Coimbatore'),
(3, 'Arun', 'arun@gmail.com', '9876543212', 'Madurai'),
(4, 'Sneha', 'sneha@gmail.com', '9876543213', 'Salem');

INSERT INTO Agents VALUES
(101, 'Kumar'),
(102, 'Divya');

INSERT INTO Policies
VALUES
(1001, 1, 101, 'Health', 12000,
 DATEADD(DAY,-335,GETDATE()),
 DATEADD(DAY,30,GETDATE()), 'Active', 'ID-SECRET-101'),

(1002, 2, 101, 'Life', 15000,
 DATEADD(DAY,-350,GETDATE()),
 DATEADD(DAY,15,GETDATE()), 'Active', 'ID-SECRET-102'),

(1003, 3, 102, 'Vehicle', 8000,
 DATEADD(DAY,-320,GETDATE()),
 DATEADD(DAY,45,GETDATE()), 'Active', 'ID-SECRET-103'),

(1004, 4, 102, 'Health', 10000,
 DATEADD(DAY,-375,GETDATE()),
 DATEADD(DAY,-10,GETDATE()), 'Active', 'ID-SECRET-104'),

(1005, 1, 101, 'Life', 20000,
 DATEADD(DAY,-335,GETDATE()),
 DATEADD(DAY,30,GETDATE()), 'Active', 'ID-SECRET-105');

 INSERT INTO Claims VALUES
(201, 1002, 5000, 'Pending'),
(202, 1003, 3000, 'Approved'),
(203, 1005, 2000, 'Rejected');

SELECT * FROM Customers;
SELECT * FROM Agents;
SELECT * FROM Policies;
SELECT * FROM Claims;
SELECT * FROM RenewalAudit;
SELECT * FROM PolicyStatusLog;


-- Create Views
CREATE VIEW vw_policy_due
AS
SELECT
    p.PolicyID,
    c.CustomerID,
    c.CustomerName,
    c.Email,
    p.PolicyType,
    p.Premium,
    p.DueDate,
    p.Status
FROM Policies p
JOIN Customers c
    ON p.CustomerID = c.CustomerID
WHERE p.DueDate >= CAST(GETDATE() AS DATE)
AND p.DueDate <= DATEADD(DAY, 30, CAST(GETDATE() AS DATE));
GO

SELECT * FROM vw_policy_due;

-- Task 2 – Stored Procedure
CREATE OR ALTER PROCEDURE usp_RenewPolicy
    @PolicyID INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @OldPremium DECIMAL(10,2);
        DECLARE @NewPremium DECIMAL(10,2);
        DECLARE @Status VARCHAR(30);

        -- Get policy details
        SELECT
            @OldPremium = Premium,
            @Status = Status
        FROM Policies WITH (UPDLOCK, HOLDLOCK)
        WHERE PolicyID = @PolicyID;

        -- Validate policy
        IF @OldPremium IS NULL
            THROW 50001, 'Policy not found', 1;

        IF @Status <> 'Active'
            THROW 50002, 'Policy is not active', 1;

        -- Check pending claims
        IF EXISTS (
            SELECT 1
            FROM Claims
            WHERE PolicyID = @PolicyID
            AND ClaimStatus = 'Pending'
        )
            THROW 50003, 'Policy has pending claims', 1;

        -- Recalculate premium (10% increase)
        SET @NewPremium = @OldPremium * 1.10;

        -- Update policy
        UPDATE Policies
        SET Premium = @NewPremium,
            DueDate = DATEADD(YEAR, 1, DueDate)
        WHERE PolicyID = @PolicyID;

        -- Insert audit record
        INSERT INTO RenewalAudit
        (
            PolicyID,
            OldPremium,
            NewPremium,
            RenewalDate,
            Remarks
        )
        VALUES
        (
            @PolicyID,
            @OldPremium,
            @NewPremium,
            GETDATE(),
            'Policy renewed successfully'
        );

        COMMIT TRANSACTION;

        SELECT
            @PolicyID AS PolicyID,
            @OldPremium AS OldPremium,
            @NewPremium AS NewPremium,
            'Renewal Successful' AS Message;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH
END;
GO


EXEC usp_RenewPolicy
    @PolicyID = 1001;

EXEC usp_RenewPolicy
    @PolicyID = 1002;

SELECT * FROM Policies;

SELECT * FROM RenewalAudit;


-- Task 3 – Functions
CREATE OR ALTER FUNCTION fn_PremiumWithNoClaimDiscount
(
    @PolicyID INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Premium DECIMAL(10,2);
    DECLARE @FinalPremium DECIMAL(10,2);

    SELECT @Premium = Premium
    FROM Policies
    WHERE PolicyID = @PolicyID;

    IF @Premium IS NULL
        RETURN 0;

    IF EXISTS (
        SELECT 1
        FROM Claims
        WHERE PolicyID = @PolicyID
    )
        SET @FinalPremium = @Premium;
    ELSE
        SET @FinalPremium = @Premium * 0.90;

    RETURN @FinalPremium;
END;
GO

SELECT
    PolicyID,
    Premium,
    dbo.fn_PremiumWithNoClaimDiscount(PolicyID)
        AS DiscountedPremium
FROM Policies;


CREATE OR ALTER FUNCTION fn_AgentRenewalQuotes
(
    @AgentID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        p.PolicyID,
        c.CustomerName,
        a.AgentName,
        p.PolicyType,
        p.Premium AS CurrentPremium,
        dbo.fn_PremiumWithNoClaimDiscount(p.PolicyID)
            AS RenewalQuote,
        p.DueDate,
        p.Status
    FROM Policies p
    JOIN Customers c
        ON p.CustomerID = c.CustomerID
    JOIN Agents a
        ON p.AgentID = a.AgentID
    WHERE p.AgentID = @AgentID
);
GO

SELECT *
FROM dbo.fn_AgentRenewalQuotes(101);

SELECT *
FROM dbo.fn_AgentRenewalQuotes(102);

-- Task 4 – Cursors
CREATE OR ALTER PROCEDURE usp_LapsePolicies
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @PolicyID INT;

    DECLARE policy_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT PolicyID
        FROM Policies
        WHERE DueDate < CAST(GETDATE() AS DATE)
        AND Status = 'Active';

    BEGIN TRY

        OPEN policy_cursor;

        FETCH NEXT FROM policy_cursor INTO @PolicyID;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            UPDATE Policies
            SET Status = 'Lapsed'
            WHERE PolicyID = @PolicyID;

            INSERT INTO PolicyStatusLog
            (
                PolicyID,
                OldStatus,
                NewStatus,
                UpdatedDate,
                Remarks
            )
            VALUES
            (
                @PolicyID,
                'Active',
                'Lapsed',
                GETDATE(),
                'Policy lapsed due to unpaid premium'
            );

            FETCH NEXT FROM policy_cursor INTO @PolicyID;
        END;

        CLOSE policy_cursor;
        DEALLOCATE policy_cursor;

    END TRY

    BEGIN CATCH

        IF CURSOR_STATUS('local', 'policy_cursor') >= 0
            CLOSE policy_cursor;

        IF CURSOR_STATUS('local', 'policy_cursor') >= -1
            DEALLOCATE policy_cursor;

        THROW;

    END CATCH
END;
GO

EXEC usp_LapsePolicies;

SELECT * FROM Policies;

SELECT * FROM PolicyStatusLog;

BEGIN TRANSACTION;

UPDATE Policies
SET Status = 'Lapsed'
OUTPUT
    inserted.PolicyID,
    deleted.Status,
    inserted.Status,
    GETDATE(),
    'Policy lapsed due to unpaid premium'
INTO PolicyStatusLog
(
    PolicyID,
    OldStatus,
    NewStatus,
    UpdatedDate,
    Remarks
)
WHERE DueDate < CAST(GETDATE() AS DATE)
AND Status = 'Active';

COMMIT TRANSACTION;

