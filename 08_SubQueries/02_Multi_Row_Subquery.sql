USE hospital_management_system;

-- ==================================================
-- Module 08 : SUBQUERIES
-- File : 02_Multiple_Row_Subquery.sql
-- Topic : Multiple Row Subqueries
-- ==================================================
#Query 1: Patients Who Visited a Cardiologist
SELECT
    patient_id,
    CONCAT(first_name,' ',last_name) AS patient_name
FROM patients
WHERE patient_id IN
(
    SELECT patient_id
    FROM appointments
    WHERE doctor_id IN
    (
        SELECT doctor_id
        FROM doctors
        WHERE specialization='Cardiology'
    )
);

#Patients who received the treatment
SELECT
    patient_id,
    CONCAT(first_name,' ',last_name) AS patient_name
FROM patients
WHERE patient_id IN
(
    SELECT patient_id
    FROM appointments
    WHERE appointment_id IN
    (
        SELECT appointment_id
        FROM treatments
    )
);

#Patients with Pending Bills
SELECT
    patient_id,
    CONCAT(first_name,' ',last_name) AS patient_name
FROM patients
WHERE patient_id IN
(
    SELECT patient_id
    FROM appointments
    WHERE appointment_id IN
    (
        SELECT appointment_id
        FROM treatments
        WHERE treatment_id IN
        (
            SELECT treatment_id
            FROM billing
            WHERE payment_status='Pending'
        )
    )
);