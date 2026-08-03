USE hospital_management_system;

-- ==================================================
-- Module 08 : SUBQUERIES
-- File : 03_Correlated_Subquery.sql
-- Topic : Correlated Subqueries
-- ==================================================
#Query 1: Doctors Having More Experience Than the Average of Their Specialization
SELECT
    d1.doctor_id,
    CONCAT(d1.first_name,' ',d1.last_name) AS doctor_name,
    d1.specialization,
    d1.years_experience
FROM doctors d1
WHERE d1.years_experience >
(
    SELECT AVG(d2.years_experience)
    FROM doctors d2
    WHERE d1.specialization = d2.specialization
);

#Query 2: Treatments Costing More Than the Average Cost of the Same Treatment Type
SELECT
    t1.treatment_id,
    t1.treatment_type,
    t1.cost
FROM treatments t1
WHERE t1.cost >
(
    SELECT AVG(t2.cost)
    FROM treatments t2
    WHERE t1.treatment_type = t2.treatment_type
);

#Query 3: Patients Who Spent More Than Their Own Average Bill
SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    COUNT(a.patient_id) AS total_patients
FROM doctors d
JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name
HAVING COUNT(a.patient_id) >
(
    SELECT AVG(patient_count)
    FROM
    (
        SELECT COUNT(*) AS patient_count
        FROM appointments
        GROUP BY doctor_id
    ) AS avg_table
);