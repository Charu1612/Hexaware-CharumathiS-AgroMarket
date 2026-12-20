USE HospitalDB;:

INSERT INTO Department (department_name)
VALUES
('Cardiology'),
('Neurology'),
('Orthopaedics'),
('Dermatology'),
('General Medicine');

SELECT * FROM Department;


INSERT INTO HospitalDB.Department (department_name)
VALUES
('Cardiology'),
('Neurology'),
('Orthopaedics'),
('Dermatology'),
('General Medicine');

SELECT * FROM HospitalDB.Department;

SHOW CREATE TABLE Department;

INSERT INTO Doctor (doctor_name, department_id)
VALUES
('Dr. Kumar', 1),
('Dr. Ravi', 2),
('Dr. Meena', 3),
('Dr. Priya', 4),
('Dr. Arjun', 5);

SELECT * FROM Doctor;

SELECT * FROM Patient;

INSERT INTO Patient
(patient_name, address, phone, insurance_id)
VALUES
('Arun', 'Chennai', '9876543210', 'INS101'),
('Priya', 'Madurai', '9876543211', 'INS102'),
('Kumar', 'Trichy', '9876543212', 'INS103'),
('Divya', 'Coimbatore', '9876543213', 'INS104'),
('Rahul', 'Salem', '9876543214', 'INS105');

SELECT * FROM Patient;

INSERT INTO Visit
(patient_id, doctor_id, visit_date, diagnosis, prescription, notes)
VALUES
(1, 1, '2026-12-01', 'Heart Pain', 'Aspirin', 'Regular checkup'),
(2, 2, '2026-12-03', 'Migraine', 'Pain relief medicine', 'Headache complaint'),
(3, 3, '2026-12-05', 'Knee Pain', 'Pain relief gel', 'Joint examination'),
(4, 4, '2026-12-10', 'Skin Allergy', 'Antihistamine', 'Skin irritation'),
(1, 1, '2026-12-15', 'High Blood Pressure', 'BP medication', 'Follow-up visit'),
(5, 5, '2026-11-20', 'Fever', 'Paracetamol', 'General consultation');

SELECT * FROM Doctor;


SELECT * FROM Department;

SELECT * FROM Patient;

INSERT INTO PatientBilling
(visit_id, bill_amount, status)
VALUES
(1, 2500, 'Paid'),
(2, 1500, 'Open'),
(3, 2000, 'Paid'),
(4, 1200, 'Open'),
(5, 1800, 'Paid'),
(6, 800, 'Open');

SELECT * FROM PatientBilling;

UPDATE Patient
SET address = 'Bangalore'
WHERE patient_id = 1;

SELECT * FROM Patient
WHERE patient_id = 1;

UPDATE PatientBilling
SET status = 'Paid'
WHERE visit_id = 2;

SELECT * FROM PatientBilling
WHERE visit_id = 2;

DELETE FROM PatientBilling
WHERE visit_id = 6;

SELECT * FROM PatientBilling;

SELECT
    p.patient_id,
    p.patient_name,
    p.address,
    v.visit_date,
    v.diagnosis
FROM Patient p
JOIN Visit v
ON p.patient_id = v.patient_id
WHERE v.visit_date >= '2026-12-01'
AND v.visit_date < '2027-01-01';

SELECT
    d.doctor_id,
    d.doctor_name,
    dep.department_name
FROM Doctor d
JOIN Department dep
ON d.department_id = dep.department_id
WHERE dep.department_name LIKE '%Cardio%';

SELECT *
FROM Doctor
WHERE doctor_name LIKE 'Dr. K%';

SELECT
    p.patient_name,
    p.address,
    d.doctor_name,
    dep.department_name,
    v.visit_date,
    v.diagnosis,
    v.prescription,
    pb.bill_amount,
    pb.status
FROM Patient p
JOIN Visit v
ON p.patient_id = v.patient_id
JOIN Doctor d
ON v.doctor_id = d.doctor_id
JOIN Department dep
ON d.department_id = dep.department_id
LEFT JOIN PatientBilling pb
ON v.visit_id = pb.visit_id;

