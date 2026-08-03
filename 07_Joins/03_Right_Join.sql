# Query 1: All Appointments with Patient Details
SELECT
    a.appointment_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    a.appointment_date,
    a.status
FROM patients p
RIGHT JOIN appointments a
ON p.patient_id = a.patient_id;
 #Query 2: Appointments Without Matching Patients
 SELECT
    a.appointment_id,
    a.appointment_date,
    a.status
FROM patients p
RIGHT JOIN appointments a
ON p.patient_id = a.patient_id
WHERE p.patient_id IS NULL;

#Query 3: All Appointments with Doctor Details
SELECT
    a.appointment_id,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    a.appointment_date
FROM doctors d
RIGHT JOIN appointments a
ON d.doctor_id = a.doctor_id;

# Complete Appointment Treatments
SELECT
    a.appointment_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    a.appointment_date,
    a.status
FROM patients p
RIGHT JOIN appointments a
ON p.patient_id = a.patient_id
LEFT JOIN doctors d
ON a.doctor_id = d.doctor_id;

#Query : Complete Treatment Report
SELECT
    t.treatment_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    t.treatment_type,
    t.cost
FROM patients p
RIGHT JOIN appointments a
ON p.patient_id = a.patient_id
LEFT JOIN doctors d
ON a.doctor_id = d.doctor_id
RIGHT JOIN treatments t
ON a.appointment_id = t.appointment_id;

#Revenue Report
SELECT
    t.treatment_type,
    SUM(b.amount) AS Total_Revenue
FROM treatments t
RIGHT JOIN billing b
ON t.treatment_id = b.treatment_id
GROUP BY t.treatment_type;

#Patient Billing Report
SELECT
    b.bill_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    b.amount,
    b.payment_method,
    b.payment_status
FROM patients p
RIGHT JOIN appointments a
ON p.patient_id = a.patient_id
RIGHT JOIN treatments t
ON a.appointment_id = t.appointment_id
RIGHT JOIN billing b
ON t.treatment_id = b.treatment_id;