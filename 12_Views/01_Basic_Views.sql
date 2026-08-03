USE hospital_management_system;

-- ==========================================
-- Module 12 : Views
-- File : 01_Basic_Views.sql
-- ==========================================

#View1: Patient Details
CREATE VIEW vw_patient_details AS

SELECT
    patient_id,
    first_name,
    last_name,
    gender,
    contact_number
FROM patients;
SELECT *
FROM vw_patient_details;

#View2: Doctor Details:
CREATE VIEW vw_doctor_details AS

SELECT
    doctor_id,
    CONCAT(first_name,' ',last_name) AS doctor_name,
    specialization,
    years_experience,
    hospital_branch
FROM doctors;
SELECT *
FROM vw_doctor_details;