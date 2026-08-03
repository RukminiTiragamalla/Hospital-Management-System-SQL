USE hospital_management_system;
-- Purpose : Verify total records in each table
-- ==========================================

SELECT COUNT(*) AS Total_Patients
FROM patients;

SELECT COUNT(*) AS Total_Doctors
FROM doctors;

SELECT COUNT(*) AS Total_Appointments
FROM appointments;

SELECT COUNT(*) AS Total_Treatments
FROM treatments;

SELECT COUNT(*) AS Total_Bills
FROM billing;