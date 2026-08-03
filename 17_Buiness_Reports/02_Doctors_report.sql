USE hospital_management_system;

-- ==========================================
-- Module 18 : Business Reports
-- File : 02_Doctor_Reports.sql
-- ==========================================

#Report1 : Total Doctors
SELECT COUNT(*) AS total_doctors
FROM doctors;

#Report 2: doctors Specialization
SELECT
    specialization,
    COUNT(*) AS total_doctors
FROM doctors
GROUP BY specialization
ORDER BY total_doctors DESC;

#Report 3: Experienced Doctors
SELECT
    doctor_id,
    CONCAT(first_name,' ',last_name) AS doctor_name,
    specialization,
    years_experience
FROM doctors
WHERE years_experience > 10
ORDER BY years_experience DESC;

#Report 4: Doctors by Hospital Branch
SELECT
    hospital_branch,
    COUNT(*) AS total_doctors
FROM doctors
GROUP BY hospital_branch
ORDER BY total_doctors DESC;

#Report 5 : Average Experience by the specialization
SELECT
    specialization,
    ROUND(AVG(years_experience),2) AS average_experience
FROM doctors
GROUP BY specialization
ORDER BY average_experience DESC;