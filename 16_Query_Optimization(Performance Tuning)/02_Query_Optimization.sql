USE hospital_management_system;

-- ==========================================
-- Module 17 : Query Optimization
-- File : 02_Analyze_Queries.sql
-- ==========================================
#Analyze the Patient Search
EXPLAIN
SELECT *
FROM patients
WHERE patient_id = 'P001';

#Analyze Doctors Search
EXPLAIN
SELECT *
FROM doctors
WHERE specialization = 'Cardiology';

#Analyze Join Query
EXPLAIN

SELECT
a.appointment_id,
p.first_name,
d.first_name,
a.appointment_date

FROM appointments a

JOIN patients p
ON a.patient_id = p.patient_id

JOIN doctors d
ON a.doctor_id = d.doctor_id;