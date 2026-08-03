USE hospital_management_system;

-- ==========================================
-- Module 13 : Indexes
-- File : 01_Create_Index.sql
-- ==========================================
# Index 1: patient Name
CREATE INDEX idx_patient_first_name
ON patients(first_name);

SELECT *
FROM patients
WHERE first_name='John';

# Index 2: Doctor Specialization
CREATE INDEX idx_doctor_specialization
ON doctors(specialization);

SELECT *
FROM doctors
WHERE specialization='Cardiology';

#Verify Performance
EXPLAIN
SELECT *
FROM doctors
WHERE specialization='Cardiology';