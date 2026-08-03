USE hospital_management_system;

-- ==========================================
-- Module 18 : Business Reports
-- File : 04_Treatment_Reports.sql
-- ==========================================
#Report 1 : Total Treatments
SELECT COUNT(*) AS total_treatments
FROM treatments;

#Report 2 : Treatments by Type
SELECT
    treatment_type,
    COUNT(*) AS total_treatments
FROM treatments
GROUP BY treatment_type
ORDER BY total_treatments DESC;

#Report 3 : Most Expensive Treatments
SELECT
    treatment_id,
    treatment_type,
    cost
FROM treatments
ORDER BY cost DESC
LIMIT 5;

#Report 4 : Average Treatment Cost
SELECT
    treatment_type,
    ROUND(AVG(cost),2) AS average_cost
FROM treatments
GROUP BY treatment_type
ORDER BY average_cost DESC;

#Report 5 : Treatment Details Report
SELECT
    t.treatment_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    t.treatment_type,
    t.cost,
    t.treatment_date
FROM treatments t
JOIN appointments a
ON t.appointment_id = a.appointment_id
JOIN patients p
ON a.patient_id = p.patient_id
JOIN doctors d
ON a.doctor_id = d.doctor_id
ORDER BY t.treatment_date DESC;