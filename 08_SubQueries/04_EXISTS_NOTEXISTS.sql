USE hospital_management_system;

-- ==========================================
-- Module 08 : Subqueries
-- File : 04_EXISTS_NOT_EXISTS.sql
-- ==========================================
##Query 1: Patients Who Have Appointments (EXISTS)
SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name
FROM patients p
WHERE EXISTS
(
    SELECT 1
    FROM appointments a
    WHERE a.patient_id = p.patient_id
);
## Query 2: Patients Without Appointments (NOT EXISTS)
SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name
FROM patients p
WHERE NOT EXISTS
(
    SELECT 1
    FROM appointments a
    WHERE a.patient_id = p.patient_id
);