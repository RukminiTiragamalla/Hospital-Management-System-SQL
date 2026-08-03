USE hospital_management_system;

-- ==========================================
-- Module 08 : Subqueries
-- File : 05_ANY_ALL.sql
-- ==========================================
#Query 1: Treatments Costlier Than ANY Treatment in Physiotherapy
SELECT
    treatment_id,
    treatment_type,
    cost
FROM treatments
WHERE cost > ANY
(
    SELECT cost
    FROM treatments
    WHERE treatment_type = 'Physiotherapy'
);

#Query 2: Treatments Costlier Than ALL Physiotherapy Treatments
SELECT
    treatment_id,
    treatment_type,
    cost
FROM treatments
WHERE cost > ALL
(
    SELECT cost
    FROM treatments
    WHERE treatment_type = 'Physiotherapy'
);

#Query 3: Doctors Having Experience Greater Than All Doctor in Pediatrics
SELECT
    doctor_id,
    CONCAT(first_name,' ',last_name) AS doctor_name,
    years_experience
FROM doctors
WHERE years_experience > ALL
(
    SELECT years_experience
    FROM doctors
    WHERE specialization = 'Pediatrics'
);

