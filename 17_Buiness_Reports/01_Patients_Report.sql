USE hospital_management_system;

-- ==========================================
-- Module 18 : Business Reports
-- File : 01_Patient_Reports.sql
-- ==========================================

-- Report 1 : Total Registered Patients
SELECT COUNT(*) AS total_patients
FROM patients;

-- Gender-wise Patient Distribution
SELECT
    gender,
    COUNT(*) AS total_patients
FROM patients
GROUP BY gender;

#Report3 - Patients Regisetred this year
SELECT
    patient_id,
    first_name,
    last_name,
    registration_date
FROM patients
WHERE YEAR(registration_date)=YEAR(CURDATE());

#Report4 - Patients with Insurance
SELECT
    patient_id,
    first_name,
    last_name,
    insurance_provider
FROM patients
WHERE insurance_provider IS NOT NULL;

-- Report : Recently Registered Patients
SELECT
    patient_id,
    first_name,
    last_name,
    registration_date
FROM patients
ORDER BY registration_date DESC
LIMIT 5;