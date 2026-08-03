use hospital_management_system;
USE hospital_management_system;

-- ==========================================================
-- Module 07 : JOINS
-- File : 01_Inner_Join.sql
-- Topic : INNER JOIN
-- ==========================================================
## Print The patient Appointment Details
SELECT a.appointment_id,
       p.patient_id,
       CONCAT(p.first_name,'',p.last_name) AS Patient_name,
       a.appointment_date,
       a.appointment_time,
       a.status
FROM patients p
INNER JOIN appointments a
ON p.patient_id=a.patient_id;
DESC appointments;

#Query 2: Doctor Appointment Schedule
SELECT a.appointment_id,
       CONCAT(d.first_name,'',d.last_name) AS doctor_name,
       d.specialization,
       a.appointment_date,
       a.appointment_time
FROM doctors d
INNER JOIN appointments a 
ON d.doctor_id=a.doctor_id;

#Query 3: Patient and Doctor Details
#Business Purpose
#Show which doctor each patient consulted.
 SELECT a.appointment_id,
        CONCAT(p.first_name,'',p.last_name) AS Patient_name,
        CONCAT(d.first_name,'',d.last_name) AS doctor_name,
        d.specialization,
        a.appointment_date,
        a.appointment_time
FROM patients p 
INNER JOIN appointments a ON p.patient_id=a.patient_id
JOIN doctors d ON a.doctor_id=d.doctor_id;

#Query 4: Appointment with Reason for Visit
 SELECT a.appointment_id,
        CONCAT(p.first_name,'',p.last_name) AS patient_name,
        a.reason_for_visit,
        a.status
FROM patients p
INNER JOIN appointments a ON p.patient_id=a.patient_id;


#Query 5: Treatments with Patient Names
SELECT
    t.treatment_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    t.treatment_type,
    t.cost
FROM treatments t
INNER JOIN appointments a
ON t.appointment_id = a.appointment_id
INNER JOIN patients p
ON a.patient_id = p.patient_id;

#Query 6: Treatments with Doctor Names
SELECT
    t.treatment_id,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    t.treatment_type,
    t.cost
FROM treatments t
INNER JOIN appointments a
ON t.appointment_id = a.appointment_id
INNER JOIN doctors d
ON a.doctor_id = d.doctor_id;

#Query 7: Complete Appointment Report
#Business Purpose
#Generate a report showing the patient, doctor, appointment, treatment, and billing information together.

SELECT
    a.appointment_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    d.specialization,
    a.appointment_date,
    a.reason_for_visit,
    t.treatment_type,
    t.cost,
    b.amount,
    b.payment_status
FROM appointments a
INNER JOIN patients p
ON a.patient_id = p.patient_id
INNER JOIN doctors d
ON a.doctor_id = d.doctor_id
INNER JOIN treatments t
ON a.appointment_id = t.appointment_id
INNER JOIN billing b
ON t.treatment_id = b.treatment_id;

#Patients with Insurance and Billing
SELECT
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    p.insurance_provider,
    b.amount,
    b.payment_status
FROM patients p
INNER JOIN appointments a
ON p.patient_id = a.patient_id
INNER JOIN treatments t
ON a.appointment_id = t.appointment_id
INNER JOIN billing b
ON t.treatment_id = b.treatment_id;

#Doctor Revenue Report

SELECT
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    d.specialization,
    b.amount
FROM doctors d
INNER JOIN appointments a
ON d.doctor_id = a.doctor_id
INNER JOIN treatments t
ON a.appointment_id = t.appointment_id
INNER JOIN billing b
ON t.treatment_id = b.treatment_id;

#Treatment And Billing Details

SELECT
    t.treatment_type,
    t.cost,
    b.amount,
    b.payment_method
FROM treatments t
INNER JOIN billing b
ON t.treatment_id = b.treatment_id;

#Patient contact with Appointment Details
SELECT
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    p.contact_number,
    a.appointment_date,
    a.status
FROM patients p
INNER JOIN appointments a
ON p.patient_id = a.patient_id;