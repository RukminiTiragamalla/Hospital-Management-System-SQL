#Query : Monthly Revenue
WITH MonthlyRevenue AS
(
    SELECT
        MONTHNAME(a.appointment_date) AS month_name,
        MONTH(a.appointment_date) AS month_no,
        SUM(b.amount) AS revenue
    FROM appointments a
    JOIN treatments t
    ON a.appointment_id=t.appointment_id
    JOIN billing b
    ON t.treatment_id=b.treatment_id
    GROUP BY MONTH(a.appointment_date),
             MONTHNAME(a.appointment_date)
)

SELECT *
FROM MonthlyRevenue
ORDER BY month_no;

#Query: Top 5 Highest Paying Patients
WITH PatientSpending AS
(
    SELECT
        p.patient_id,
        CONCAT(p.first_name,' ',p.last_name) AS patient_name,
        SUM(b.amount) AS total_spent
    FROM patients p
    JOIN appointments a
    ON p.patient_id=a.patient_id
    JOIN treatments t
    ON a.appointment_id=t.appointment_id
    JOIN billing b
    ON t.treatment_id=b.treatment_id
    GROUP BY p.patient_id,p.first_name,p.last_name
)

SELECT *
FROM PatientSpending
ORDER BY total_spent DESC
LIMIT 5;