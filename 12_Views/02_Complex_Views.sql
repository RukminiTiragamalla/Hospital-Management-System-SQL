USE hospital_management_system;

-- ==========================================
-- Module 12 : Views
-- File : 02_Complex_Views.sql
-- ==========================================

#View 1: patient Appointment Details
CREATE VIEW vw_patient_appointments AS

SELECT
    a.appointment_id,
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    d.specialization,
    a.appointment_date,
    a.appointment_time,
    a.status

FROM appointments a
JOIN patients p
    ON a.patient_id = p.patient_id
JOIN doctors d
    ON a.doctor_id = d.doctor_id;
SELECT *
FROM vw_patient_appointments;

#View 2: patient Billing Summary
CREATE VIEW vw_patient_billing AS

SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    t.treatment_type,
    t.cost,
    b.amount,
    b.payment_status

FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
JOIN billing b
    ON t.treatment_id = b.treatment_id;
    
SELECT *
FROM vw_patient_billing;

#View 3: Doctor Revenue Summary
CREATE VIEW vw_doctor_revenue AS

SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    d.specialization,
    SUM(b.amount) AS total_revenue

FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
JOIN billing b
    ON t.treatment_id = b.treatment_id

GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name,
    d.specialization;
SELECT *
FROM vw_doctor_revenue;

#View : patient Treatment History
CREATE VIEW vw_patient_treatment_history AS

SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    a.appointment_date,
    d.specialization,
    t.treatment_type,
    t.cost,
    b.amount,
    b.payment_status

FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN doctors d
    ON a.doctor_id = d.doctor_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
JOIN billing b
    ON t.treatment_id = b.treatment_id;
SELECT *
FROM vw_patient_treatment_history;