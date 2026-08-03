USE hospital_management_system;

-- ==========================================
-- Module 17 : Query Optimization
-- File : 03_Optimization_Tips.sql
-- ==========================================
#Tip 1 : Avoid SELECT *

#❌ Bad Practice

SELECT *
FROM patients;

#✅ Good Practice

SELECT
    patient_id,
    first_name,
    last_name,
    contact_number
FROM patients;
#Tip 2 : Use Indexes on Frequently Searched Columns
#Example

CREATE INDEX idx_doctor_specialization
ON doctors(specialization);

#Now check:

EXPLAIN
SELECT *
FROM doctors
WHERE specialization='Cardiology';
#Tip 3 : Use WHERE Clause
#❌ Bad

SELECT *
FROM billing;

#✅ Good

SELECT *
FROM billing
WHERE payment_status='Pending';

#This reduces unnecessary data retrieval.

#Tip 4 : Use LIMIT

#Instead of retrieving all records:

SELECT *
FROM appointments
LIMIT 10;

#Useful for dashboards and pagination.

#Tip 5 : Avoid Functions on Indexed Columns

#❌ Bad

SELECT *
FROM patients
WHERE YEAR(registration_date)=2025;

#✅ Good

SELECT *
FROM patients
WHERE registration_date BETWEEN '2025-01-01' AND '2025-12-31';

#Reason: Applying a function to an indexed column can prevent MySQL from using the index efficiently.

#Tip 6 : Use INNER JOIN Instead of Subqueries (When Appropriate)

#Instead of:

SELECT *
FROM patients
WHERE patient_id IN
(
    SELECT patient_id
    FROM appointments
);

#Use:

SELECT DISTINCT p.*
FROM patients p
INNER JOIN appointments a
ON p.patient_id=a.patient_id;
#Tip 7 : Create Indexes on Foreign Keys
CREATE INDEX idx_patient
ON appointments(patient_id);

CREATE INDEX idx_doctor
ON appointments(doctor_id);

CREATE INDEX idx_treatment
ON billing(treatment_id);

#These indexes improve JOIN performance.

#Tip 8 : Analyze Queries Using EXPLAIN
EXPLAIN

SELECT
p.first_name,
d.first_name

FROM appointments a

JOIN patients p
ON a.patient_id=p.patient_id

JOIN doctors d
ON a.doctor_id=d.doctor_id;