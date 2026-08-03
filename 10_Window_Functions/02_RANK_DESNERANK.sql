USE hospital_management_system;

-- ==========================================
-- Module 10 : Window Functions
-- File : 02_RANK_DENSE_RANK.sql
-- ==========================================
#Query 1: rank the doctors by experience
SELECT
    doctor_id,
    CONCAT(first_name,' ',last_name) AS doctor_name,
    specialization,
    years_experience,
    RANK() OVER(
        ORDER BY years_experience DESC
    ) AS experience_rank
FROM doctors;

#Dense rank the dcotors by experience
SELECT
    doctor_id,
    CONCAT(first_name,' ',last_name) AS doctor_name,
    specialization,
    years_experience,
    RANK() OVER(
        ORDER BY years_experience DESC
    ) AS experience_rank
FROM doctors;