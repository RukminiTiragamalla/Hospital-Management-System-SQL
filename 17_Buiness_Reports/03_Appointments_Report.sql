USE hospital_management_system;

-- ==========================================
-- Module 18 : Business Reports
-- File : 03_Appointment_Reports.sql
-- ==========================================
#Report 1 : Total Appointments
SELECT COUNT(*) AS total_appointments
FROM appointments;

#Report 2 : Appointment Status Report
SELECT
    status,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY status
ORDER BY total_appointments DESC;

#Report 3 : Doctor-wise Appointment Count
SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    doctor_name
ORDER BY total_appointments DESC;

#Report 4 : Daily Appointment Report
SELECT
    appointment_date,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY appointment_date
ORDER BY appointment_date;

#Report 5: Patient Appointment History
SELECT
    a.appointment_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    a.appointment_date,
    a.appointment_time,
    a.reason_for_visit,
    a.status
FROM appointments a
JOIN patients p
ON a.patient_id = p.patient_id
JOIN doctors d
ON a.doctor_id = d.doctor_id
ORDER BY a.appointment_date DESC;