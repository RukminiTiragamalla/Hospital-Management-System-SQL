USE hospital_management_system;

-- ==================================================
-- Module 08 : Subqueries
-- File : 06_Complex_Business_Problems.sql
-- ==================================================
#Query 1: Top 5 Highest Paying Patients
SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    SUM(b.amount) AS total_spent
FROM patients p
JOIN appointments a ON p.patient_id=a.patient_id
JOIN treatments t ON a.appointment_id=t.appointment_id
JOIN billing b ON t.treatment_id=b.treatment_id
GROUP BY p.patient_id,p.first_name,p.last_name
ORDER BY total_spent DESC
LIMIT 5;

#Query 2:Doctors Generating the Highest Revenue
SELECT
    doctor_name,
    total_revenue
FROM
(
    SELECT
        CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
        SUM(b.amount) AS total_revenue
    FROM doctors d
    JOIN appointments a ON d.doctor_id=a.doctor_id
    JOIN treatments t ON a.appointment_id=t.appointment_id
    JOIN billing b ON t.treatment_id=b.treatment_id
    GROUP BY d.doctor_id,d.first_name,d.last_name
) AS revenue_report
WHERE total_revenue =
(
    SELECT MAX(total_revenue)
    FROM
    (
        SELECT SUM(b.amount) AS total_revenue
        FROM doctors d
        JOIN appointments a ON d.doctor_id=a.doctor_id
        JOIN treatments t ON a.appointment_id=t.appointment_id
        JOIN billing b ON t.treatment_id=b.treatment_id
        GROUP BY d.doctor_id
    ) AS x
);

#Query 3: Branch with Highest Revenue
SELECT
    hospital_branch,
    revenue
FROM
(
    SELECT
        d.hospital_branch,
        SUM(b.amount) AS revenue
    FROM doctors d
    JOIN appointments a ON d.doctor_id=a.doctor_id
    JOIN treatments t ON a.appointment_id=t.appointment_id
    JOIN billing b ON t.treatment_id=b.treatment_id
    GROUP BY d.hospital_branch
) AS branch_report
WHERE revenue =
(
    SELECT MAX(revenue)
    FROM
    (
        SELECT
            SUM(b.amount) AS revenue
        FROM doctors d
        JOIN appointments a ON d.doctor_id=a.doctor_id
        JOIN treatments t ON a.appointment_id=t.appointment_id
        JOIN billing b ON t.treatment_id=b.treatment_id
        GROUP BY d.hospital_branch
    ) AS x
);

#Query 4 :PAtients spending above average
SELECT
    patient_name,
    total_spent
FROM
(
    SELECT
        CONCAT(p.first_name,' ',p.last_name) AS patient_name,
        SUM(b.amount) AS total_spent
    FROM patients p
    JOIN appointments a ON p.patient_id=a.patient_id
    JOIN treatments t ON a.appointment_id=t.appointment_id
    JOIN billing b ON t.treatment_id=b.treatment_id
    GROUP BY p.patient_id,p.first_name,p.last_name
) AS patient_report
WHERE total_spent >
(
    SELECT AVG(total_spent)
    FROM
    (
        SELECT SUM(b.amount) AS total_spent
        FROM patients p
        JOIN appointments a ON p.patient_id=a.patient_id
        JOIN treatments t ON a.appointment_id=t.appointment_id
        JOIN billing b ON t.treatment_id=b.treatment_id
        GROUP BY p.patient_id
    ) AS x
);

#Specialization with Highest Revenue
SELECT
    specialization,
    revenue
FROM
(
    SELECT
        d.specialization,
        SUM(b.amount) AS revenue
    FROM doctors d
    JOIN appointments a ON d.doctor_id=a.doctor_id
    JOIN treatments t ON a.appointment_id=t.appointment_id
    JOIN billing b ON t.treatment_id=b.treatment_id
    GROUP BY d.specialization
) AS speciality_report
ORDER BY revenue DESC
LIMIT 1;

#Monthly Revenue Report
SELECT
    MONTHNAME(a.appointment_date) AS month,
    SUM(b.amount) AS revenue
FROM appointments a
JOIN treatments t ON a.appointment_id=t.appointment_id
JOIN billing b ON t.treatment_id=b.treatment_id
GROUP BY MONTH(a.appointment_date),MONTHNAME(a.appointment_date)
ORDER BY MONTH(a.appointment_date);

#Hospital Executive Dashboard
SELECT
    (SELECT COUNT(*) FROM patients) AS total_patients,
    (SELECT COUNT(*) FROM doctors) AS total_doctors,
    (SELECT COUNT(*) FROM appointments) AS total_appointments,
    (SELECT COUNT(*) FROM treatments) AS total_treatments,
    (SELECT COUNT(*) FROM billing) AS total_bills,
    (SELECT SUM(amount) FROM billing) AS total_revenue,
    (SELECT AVG(amount) FROM billing) AS average_bill;