USE hospital_management_system;

-- ==========================================
-- Module 09 : CTEs
-- File : 04_CTE_Business_Reports.sql
-- ==========================================
#Query 1: Top 5 Revenue Generating Doctors
WITH DoctorRevenue AS
(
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
    GROUP BY d.doctor_id,d.first_name,d.last_name,d.specialization
)

SELECT *
FROM DoctorRevenue
ORDER BY total_revenue DESC
LIMIT 5;