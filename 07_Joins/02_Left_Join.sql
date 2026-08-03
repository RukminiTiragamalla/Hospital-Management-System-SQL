USE hospital_management_system;

-- ==========================================================
-- Module 07 : JOINS
-- File : 02_Left_Join.sql
-- Topic : LEFT JOIN
-- ==========================================================

#Query 1: All Patients and Their Appointments
SELECT a.appointment_id,
       CONCAT(p.first_name,'',p.last_name) AS Patient_name,
       a.appointment_date,
       a.appointment_time,
       a.status
FROM patients p 
LEFT JOIN appointments a
ON p.patient_id=a.patient_id;

#Query 2: Patients Without Any Appointments
SELECT p.patient_id,
       CONCAT(p.first_name,'',p.last_name) AS Patient_name
FROM patients p 
LEFT JOIN appointments a
ON p.patient_id=a.patient_id
WHERE a.appointment_id IS NULL;

#Query 3: All Doctors and Their Appointments
SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    a.appointment_id,
    a.appointment_date
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id;

#Quer: Patient Appointment Summary
SELECT
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    a.appointment_date,
    a.status
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
ORDER BY Patient_Name;
 
#Query : Complete Patient Treatment History
SELECT
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    t.treatment_type,
    t.cost
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
LEFT JOIN treatments t
ON a.appointment_id = t.appointment_id;

#Query 12: Complete Patient Billing Summary
SELECT
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    b.amount,
    b.payment_status
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
LEFT JOIN treatments t
ON a.appointment_id = t.appointment_id
LEFT JOIN billing b
ON t.treatment_id = b.treatment_id;

#Query : Doctor Appointment Count
SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    COUNT(a.appointment_id) AS Total_Appointments
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name;

#Query : Patient Treatment Count
SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    COUNT(t.treatment_id) AS Total_Treatments
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
LEFT JOIN treatments t
ON a.appointment_id = t.appointment_id
GROUP BY p.patient_id, p.first_name, p.last_name;

#Query : Doctor Revenue Summary
SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    IFNULL(SUM(b.amount), 0) AS Total_Revenue
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id
LEFT JOIN treatments t
ON a.appointment_id = t.appointment_id
LEFT JOIN billing b
ON t.treatment_id = b.treatment_id
GROUP BY d.doctor_id, d.first_name, d.last_name;