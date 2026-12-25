CREATE DATABASE HospitalDB;
GO

USE HospitalDB;
GO

CREATE TABLE wards (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100),
    capacity INT,
    occupied_beds INT DEFAULT 0
);
GO

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    ward_id INT,
    admission_date DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
);
GO

CREATE TABLE admission_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    admission_id INT,
    patient_name VARCHAR(100),
    ward_id INT,
    operation VARCHAR(10),
    changed_at DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE ward_alerts (
    alert_id INT PRIMARY KEY,
    ward_id INT,
    alert_type VARCHAR(30),
    alert_message VARCHAR(255),
    alert_time DATETIME DEFAULT GETDATE()
);
GO

INSERT INTO wards VALUES
(1, 'General Ward', 3, 2),
(2, 'ICU', 2, 1),
(3, 'Emergency Ward', 4, 2);
GO

INSERT INTO admissions
(admission_id, patient_name, ward_id)
VALUES
(101, 'Ravi', 1),
(102, 'Priya', 1),
(103, 'Arun', 2),
(104, 'Sneha', 3),
(105, 'Kiran', 3);
GO

--  Task 1. Trigger to block admission when ward is full

CREATE OR ALTER TRIGGER trg_check_bed_capacity
ON admissions
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM wards w
        JOIN (
            SELECT ward_id, COUNT(*) AS new_admissions
            FROM inserted
            GROUP BY ward_id
        ) i ON w.ward_id = i.ward_id
        WHERE w.occupied_beds + i.new_admissions > w.capacity
    )
    BEGIN
        THROW 50001, 'Admission rejected: Ward bed capacity exceeded.', 1;
    END;

    INSERT INTO admissions
    (admission_id, patient_name, ward_id, admission_date)
    SELECT admission_id, patient_name, ward_id, admission_date
    FROM inserted;

    UPDATE w
    SET occupied_beds = occupied_beds + i.new_admissions
    FROM wards w
    JOIN (
        SELECT ward_id, COUNT(*) AS new_admissions
        FROM inserted
        GROUP BY ward_id
    ) i ON w.ward_id = i.ward_id;
END;
GO

-- Task 2. AFTER INSERT/UPDATE/DELETE audit trigger
CREATE OR ALTER TRIGGER trg_admission_audit
ON admissions
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO admission_audit
    (admission_id, patient_name, ward_id, operation)

    SELECT
        COALESCE(i.admission_id, d.admission_id),
        COALESCE(i.patient_name, d.patient_name),
        COALESCE(i.ward_id, d.ward_id),
        CASE
            WHEN d.admission_id IS NULL THEN 'INSERT'
            WHEN i.admission_id IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END
    FROM inserted i
    FULL OUTER JOIN deleted d
        ON i.admission_id = d.admission_id;
END;
GO

-- Task 3. Test multi-row insert

INSERT INTO admissions
(admission_id, patient_name, ward_id)
VALUES
(106, 'Manoj', 1),
(107, 'Divya', 1),
(108, 'Pooja', 2);
GO

SELECT * FROM wards;

SELECT * FROM admissions;

SELECT * FROM admission_audit;