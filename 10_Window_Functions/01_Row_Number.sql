#Query 1:Assign Ranks to the Doctors by Experience
SELECT
    doctor_id,
    CONCAT(first_name,' ',last_name) AS doctor_name,
    specialization,
    years_experience,
    ROW_NUMBER() OVER(
        ORDER BY years_experience DESC
    ) AS row_num
FROM doctors;

#Query : Rank the patients by Total Spending
WITH PatientSpending AS
(
    SELECT
        p.patient_id,
        CONCAT(p.first_name,' ',p.last_name) AS patient_name,
        SUM(b.amount) AS total_spent
    FROM patients p
    JOIN appointments a
        ON p.patient_id = a.patient_id
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY p.patient_id,p.first_name,p.last_name
)

SELECT
    patient_name,
    total_spent,
    ROW_NUMBER() OVER(
        ORDER BY total_spent DESC
    ) AS spending_rank
FROM PatientSpending;

#Query: Number the doctor within each specialization
WITH PatientSpending AS
(
    SELECT
        p.patient_id,
        CONCAT(p.first_name,' ',p.last_name) AS patient_name,
        SUM(b.amount) AS total_spent
    FROM patients p
    JOIN appointments a
        ON p.patient_id = a.patient_id
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY p.patient_id,p.first_name,p.last_name
)

SELECT
    patient_name,
    total_spent,
    ROW_NUMBER() OVER(
        ORDER BY total_spent DESC
    ) AS spending_rank
FROM PatientSpending;