USE hospital_management_system;

-- ==========================================
-- Module 09 : CTEs
-- File : 02_Multiple_CTEs.sql
-- ==========================================
#Query 1: Doctor Revenue and Patient Count
WITH DoctorRevenue AS
(
    SELECT
        d.doctor_id,
        CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
        SUM(b.amount) AS revenue
    FROM doctors d
    JOIN appointments a
        ON d.doctor_id = a.doctor_id
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY d.doctor_id,d.first_name,d.last_name
),

PatientCount AS
(
    SELECT
        doctor_id,
        COUNT(DISTINCT patient_id) AS total_patients
    FROM appointments
    GROUP BY doctor_id
)

SELECT
    dr.doctor_name,
    pc.total_patients,
    dr.revenue
FROM DoctorRevenue dr
JOIN PatientCount pc
ON dr.doctor_id = pc.doctor_id
ORDER BY dr.revenue DESC;

#Query 2: Branch Revenue Report
WITH BranchRevenue AS
(
    SELECT
        d.hospital_branch,
        SUM(b.amount) AS revenue
    FROM doctors d
    JOIN appointments a
        ON d.doctor_id = a.doctor_id
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY d.hospital_branch
),

AverageRevenue AS
(
    SELECT AVG(revenue) AS avg_revenue
    FROM BranchRevenue
)

SELECT
    br.hospital_branch,
    br.revenue
FROM BranchRevenue br
JOIN AverageRevenue ar
ON br.revenue > ar.avg_revenue;

#Doctor Performance Dashboard
WITH PatientCount AS
(
    SELECT
        doctor_id,
        COUNT(DISTINCT patient_id) AS patients
    FROM appointments
    GROUP BY doctor_id
),

AppointmentCount AS
(
    SELECT
        doctor_id,
        COUNT(*) AS appointments
    FROM appointments
    GROUP BY doctor_id
)

SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    pc.patients,
    ac.appointments
FROM doctors d
JOIN PatientCount pc
ON d.doctor_id = pc.doctor_id
JOIN AppointmentCount ac
ON d.doctor_id = ac.doctor_id;

#Hospital Summary Report
WITH PatientCount AS
(
    SELECT
        doctor_id,
        COUNT(DISTINCT patient_id) AS patients
    FROM appointments
    GROUP BY doctor_id
),

AppointmentCount AS
(
    SELECT
        doctor_id,
        COUNT(*) AS appointments
    FROM appointments
    GROUP BY doctor_id
)

SELECT
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
    pc.patients,
    ac.appointments
FROM doctors d
JOIN PatientCount pc
ON d.doctor_id = pc.doctor_id
JOIN AppointmentCount ac
ON d.doctor_id = ac.doctor_id;