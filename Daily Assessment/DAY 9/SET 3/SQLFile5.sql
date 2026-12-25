CREATE DATABASE TelecomDB;
GO

USE TelecomDB;
GO

CREATE TABLE Subscribers (
    SubscriberID INT PRIMARY KEY,
    SubscriberName VARCHAR(100),
    PhoneNumber VARCHAR(15),
    SubscriberType VARCHAR(20),
    Balance DECIMAL(10,2),
    ValidityDate DATE
);

CREATE TABLE RechargePlans (
    PlanID INT PRIMARY KEY,
    PlanName VARCHAR(100),
    Amount DECIMAL(10,2),
    ValidityDays INT
);

CREATE TABLE RechargeHistory (
    RechargeID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT,
    PlanID INT,
    RechargeAmount DECIMAL(10,2),
    RechargeDate DATE,

    FOREIGN KEY (SubscriberID)
    REFERENCES Subscribers(SubscriberID),

    FOREIGN KEY (PlanID)
    REFERENCES RechargePlans(PlanID)
);

CREATE TABLE NotificationLog (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT,
    Message VARCHAR(200),
    NotificationDate DATETIME,
    IsRead BIT,

    FOREIGN KEY (SubscriberID)
    REFERENCES Subscribers(SubscriberID)
);

INSERT INTO Subscribers VALUES
(1, 'Ravi', '9876543210', 'Prepaid', 30, DATEADD(DAY, 10, GETDATE())),
(2, 'Priya', '9876543211', 'Prepaid', 120, DATEADD(DAY, 25, GETDATE())),
(3, 'Arun', '9876543212', 'Prepaid', 45, DATEADD(DAY, 5, GETDATE())),
(4, 'Sneha', '9876543213', 'Postpaid', 20, DATEADD(DAY, 15, GETDATE())),
(5, 'Kiran', '9876543214', 'Prepaid', 10, DATEADD(DAY, 2, GETDATE()));

INSERT INTO RechargePlans VALUES
(101, 'Basic Plan', 50, 28),
(102, 'Standard Plan', 100, 56),
(103, 'Premium Plan', 200, 84);

INSERT INTO RechargeHistory
(SubscriberID, PlanID, RechargeAmount, RechargeDate)
VALUES
(1, 101, 50, DATEADD(DAY, -20, GETDATE())),
(1, 102, 100, DATEADD(DAY, -10, GETDATE())),
(1, 101, 50, DATEADD(DAY, -5, GETDATE())),
(2, 103, 200, DATEADD(DAY, -15, GETDATE())),
(2, 102, 100, DATEADD(DAY, -5, GETDATE())),
(3, 101, 50, DATEADD(DAY, -10, GETDATE())),
(5, 101, 50, DATEADD(DAY, -2, GETDATE()));

SELECT * FROM Subscribers;
SELECT * FROM RechargePlans;
SELECT * FROM RechargeHistory;
SELECT * FROM NotificationLog;

-- Task 1 – Create Views

CREATE VIEW vw_prepaid_subscribers
AS
SELECT
    SubscriberID,
    SubscriberName,
    PhoneNumber,
    Balance,
    ValidityDate
FROM Subscribers
WHERE SubscriberType = 'Prepaid';
GO

SELECT * FROM vw_prepaid_subscribers;

CREATE VIEW vw_recharge_summary
AS
SELECT
    s.SubscriberID,
    s.SubscriberName,
    COUNT(r.RechargeID) AS TotalRecharges,
    ISNULL(SUM(r.RechargeAmount), 0) AS TotalRechargeAmount
FROM Subscribers s
LEFT JOIN RechargeHistory r
    ON s.SubscriberID = r.SubscriberID
GROUP BY
    s.SubscriberID,
    s.SubscriberName;
GO

SELECT * FROM vw_recharge_summary;

CREATE VIEW vw_prepaid_only
AS
SELECT *
FROM Subscribers
WHERE SubscriberType = 'Prepaid'
WITH CHECK OPTION;
GO

SELECT * FROM vw_prepaid_only;

SELECT *
FROM vw_prepaid_only
WHERE SubscriberType = 'Postpaid';

-- Task 2 – Stored Procedure

CREATE OR ALTER PROCEDURE usp_Recharge
    @SubscriberID INT,
    @PlanID INT,
    @NewBalance DECIMAL(10,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @Amount DECIMAL(10,2);
        DECLARE @ValidityDays INT;
        DECLARE @CurrentBalance DECIMAL(10,2);

        -- Get plan details
        SELECT
            @Amount = Amount,
            @ValidityDays = ValidityDays
        FROM RechargePlans
        WHERE PlanID = @PlanID;

        -- Validate plan
        IF @Amount IS NULL
            THROW 50001, 'Invalid recharge plan', 1;

        -- Validate amount
        IF @Amount <= 0
            THROW 50002, 'Recharge amount must be greater than zero', 1;

        -- Get subscriber balance
        SELECT @CurrentBalance = Balance
        FROM Subscribers WITH (UPDLOCK, HOLDLOCK)
        WHERE SubscriberID = @SubscriberID
        AND SubscriberType = 'Prepaid';

        -- Validate subscriber
        IF @CurrentBalance IS NULL
            THROW 50003, 'Invalid prepaid subscriber', 1;

        -- Calculate new balance
        SET @NewBalance = @CurrentBalance + @Amount;

        -- Update subscriber
        UPDATE Subscribers
        SET
            Balance = @NewBalance,
            ValidityDate = DATEADD(
                DAY,
                @ValidityDays,
                CASE
                    WHEN ValidityDate < CAST(GETDATE() AS DATE)
                    THEN CAST(GETDATE() AS DATE)
                    ELSE ValidityDate
                END
            )
        WHERE SubscriberID = @SubscriberID;

        -- Insert recharge history
        INSERT INTO RechargeHistory
        (
            SubscriberID,
            PlanID,
            RechargeAmount,
            RechargeDate
        )
        VALUES
        (
            @SubscriberID,
            @PlanID,
            @Amount,
            GETDATE()
        );

        COMMIT TRANSACTION;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH
END;
GO

DECLARE @Balance DECIMAL(10,2);

EXEC usp_Recharge
    @SubscriberID = 1,
    @PlanID = 101,
    @NewBalance = @Balance OUTPUT;

SELECT @Balance AS NewBalance;

DECLARE @Balance DECIMAL(10,2);

EXEC usp_Recharge
    @SubscriberID = 1,
    @PlanID = 999,
    @NewBalance = @Balance OUTPUT;

SELECT * FROM Subscribers;

SELECT * FROM RechargeHistory;

-- Task 3: Create Functions

USE TelecomDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft
(
    @SubscriberID INT
)
RETURNS INT
AS
BEGIN
    DECLARE @Days INT;

    SELECT @Days =
        CASE
            WHEN ValidityDate < CAST(GETDATE() AS DATE) THEN 0
            ELSE DATEDIFF(DAY, CAST(GETDATE() AS DATE), ValidityDate)
        END
    FROM Subscribers
    WHERE SubscriberID = @SubscriberID;

    RETURN ISNULL(@Days, 0);
END;
GO

SELECT
    SubscriberID,
    SubscriberName,
    dbo.fn_ValidityDaysLeft(SubscriberID) AS ValidityDaysLeft
FROM Subscribers;

CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges
(
    @SubscriberID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (5)
        RechargeID,
        SubscriberID,
        PlanID,
        RechargeAmount,
        RechargeDate
    FROM RechargeHistory
    WHERE SubscriberID = @SubscriberID
    ORDER BY RechargeDate DESC, RechargeID DESC
);
GO

SELECT *
FROM dbo.fn_LastFiveRecharges(1);

-- Task 4: Cursors and Set-Based INSERT
CREATE OR ALTER PROCEDURE usp_LowBalanceNotification
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SubscriberID INT;

    DECLARE subscriber_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT SubscriberID
        FROM Subscribers
        WHERE Balance < 50;

    BEGIN TRY
        OPEN subscriber_cursor;

        FETCH NEXT FROM subscriber_cursor INTO @SubscriberID;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            INSERT INTO NotificationLog
            (
                SubscriberID,
                Message,
                NotificationDate,
                IsRead
            )
            VALUES
            (
                @SubscriberID,
                'Your prepaid balance is below 50. Please recharge.',
                GETDATE(),
                0
            );

            FETCH NEXT FROM subscriber_cursor INTO @SubscriberID;
        END;

        CLOSE subscriber_cursor;
        DEALLOCATE subscriber_cursor;

    END TRY
    BEGIN CATCH

        IF CURSOR_STATUS('local', 'subscriber_cursor') >= 0
            CLOSE subscriber_cursor;

        IF CURSOR_STATUS('local', 'subscriber_cursor') >= -1
            DEALLOCATE subscriber_cursor;

        THROW;
    END CATCH
END;
GO

EXEC usp_LowBalanceNotification;

SELECT * FROM NotificationLog;

INSERT INTO NotificationLog
(
    SubscriberID,
    Message,
    NotificationDate,
    IsRead
)
SELECT
    SubscriberID,
    'Your prepaid balance is below 50. Please recharge.',
    GETDATE(),
    0
FROM Subscribers
WHERE Balance < 50;

DECLARE @StartTime DATETIME2;
DECLARE @EndTime DATETIME2;

SET @StartTime = SYSDATETIME();

EXEC usp_LowBalanceNotification;

SET @EndTime = SYSDATETIME();

SELECT
    'Cursor' AS Method,
    DATEDIFF(MICROSECOND, @StartTime, @EndTime)
    AS ExecutionTimeMicroseconds;

    DECLARE @StartTime DATETIME2;
DECLARE @EndTime DATETIME2;

SET @StartTime = SYSDATETIME();

INSERT INTO NotificationLog
(
    SubscriberID,
    Message,
    NotificationDate,
    IsRead
)
SELECT
    SubscriberID,
    'Your prepaid balance is below 50. Please recharge.',
    GETDATE(),
    0
FROM Subscribers
WHERE Balance < 50;

SET @EndTime = SYSDATETIME();

SELECT
    'Set-Based' AS Method,
    DATEDIFF(MICROSECOND, @StartTime, @EndTime)
    AS ExecutionTimeMicroseconds;

DELETE FROM NotificationLog;