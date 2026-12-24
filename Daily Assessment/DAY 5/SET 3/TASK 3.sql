USE HospitalDB;

ALTER TABLE Patient
ADD insurance_id VARCHAR(30);

DESC Patient;

RENAME TABLE Billing TO PatientBilling;

SHOW TABLES;

SHOW CREATE TABLE PatientBilling;

ALTER TABLE PatientBilling
DROP FOREIGN KEY fk_billing_visit;

SHOW CREATE TABLE PatientBilling;

DESC Patient;

SHOW TABLES;

SHOW CREATE TABLE PatientBilling;

