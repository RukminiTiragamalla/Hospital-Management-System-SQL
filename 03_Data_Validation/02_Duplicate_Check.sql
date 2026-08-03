USE hospital_management_system;
-- Purpose : Check duplicate primary keys
-- ==========================================

-- Duplicate Patient IDs
SELECT patient_id, COUNT(*) AS Duplicate_Count
FROM patients
GROUP BY patient_id
HAVING COUNT(*) > 1;

-- Duplicate Doctor IDs
SELECT doctor_id, COUNT(*) AS Duplicate_Count
FROM doctors
GROUP BY doctor_id
HAVING COUNT(*) > 1;

-- Duplicate Appointment IDs
SELECT appointment_id, COUNT(*) AS Duplicate_Count
FROM appointments
GROUP BY appointment_id
HAVING COUNT(*) > 1;

-- Duplicate Treatment IDs
SELECT treatment_id, COUNT(*) AS Duplicate_Count
FROM treatments
GROUP BY treatment_id
HAVING COUNT(*) > 1;

-- Duplicate Bill IDs
SELECT bill_id, COUNT(*) AS Duplicate_Count
FROM billing
GROUP BY bill_id
HAVING COUNT(*) > 1;