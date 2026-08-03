USE hospital_management_system;

-- ==========================================================
-- Module 08 : SUBQUERIES
-- File : 01_Single_Row_Subquery.sql
-- Topic : Single Row Subqueries
-- ==========================================================
#Query 1: Patients with Bill Amount Greater Than Average Bill
SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    b.amount
FROM patients p
JOIN appointments a
ON p.patient_id = a.patient_id
JOIN treatments t
ON a.appointment_id = t.appointment_id
JOIN billing b
ON t.treatment_id = b.treatment_id
WHERE b.amount >
(
    SELECT AVG(amount)
    FROM billing
);
#Patients Older Than the Average Age
SELECT
    patient_id,
    CONCAT(first_name,' ',last_name) AS Patient_Name,
    date_of_birth
FROM patients
WHERE date_of_birth <
(
    SELECT DATE_SUB(CURDATE(),
                    INTERVAL
                    (
                        SELECT AVG(TIMESTAMPDIFF(YEAR,date_of_birth,CURDATE()))
                        FROM patients
                    ) YEAR)
);
#Treatments Costing More Than Average Treatment Cost
SELECT
    treatment_id,
    treatment_type,
    cost
FROM treatments
WHERE cost >
(
    SELECT AVG(cost)
    FROM treatments
);

#Most Experienced Dcotors
SELECT
    doctor_id,
    CONCAT(first_name,' ',last_name) AS Doctor_Name,
    years_experience
FROM doctors
WHERE years_experience =
(
    SELECT MAX(years_experience)
    FROM doctors
);
