
CREATE DATABASE HospitalDB;

USE HospitalDB;

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(15)
);

CREATE TABLE Department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,

    CONSTRAINT fk_doctor_department
    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);

CREATE TABLE Visit (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255),
    prescription TEXT,
    notes TEXT,

    CONSTRAINT fk_visit_patient
    FOREIGN KEY (patient_id)
    REFERENCES Patient(patient_id),

    CONSTRAINT fk_visit_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES Doctor(doctor_id)
);

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'Open',

    CONSTRAINT chk_bill_amount
    CHECK (bill_amount >= 0),

    CONSTRAINT fk_billing_visit
    FOREIGN KEY (visit_id)
    REFERENCES Visit(visit_id)
);

DELIMITER //

CREATE TRIGGER check_visit_date_insert
BEFORE INSERT ON Visit
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Future visit dates are not allowed';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER check_visit_date_update
BEFORE UPDATE ON Visit
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Future visit dates are not allowed';
    END IF;
END //

DELIMITER ;

USE HospitalDB;

SHOW TABLES;
