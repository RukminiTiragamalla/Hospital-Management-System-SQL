USE hospital_management_system;

-- ==========================================
-- Module 17 : Query Optimization
-- File : 01_Explain.sql
-- ==========================================
#Query 1: patients Search
EXPLAIN
SELECT *
FROM patients
WHERE patient_id='P001';

#Doctors Search
EXPLAIN
SELECT *
FROM doctors
WHERE specialization='Cardiology';

#Appointment Lookup
EXPLAIN
SELECT *
FROM appointments
WHERE doctor_id='D001';

#Pending Bills
EXPLAIN
SELECT *
FROM billing
WHERE payment_status='Pending';

#Join Query
EXPLAIN

SELECT
p.first_name,
p.last_name,
d.first_name,
d.last_name
FROM appointments a
JOIN patients p
ON a.patient_id=p.patient_id
JOIN doctors d
ON a.doctor_id=d.doctor_id;