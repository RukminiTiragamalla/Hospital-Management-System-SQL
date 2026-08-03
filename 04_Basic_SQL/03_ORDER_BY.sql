-- Patients by registration date
SELECT *
FROM patients
ORDER BY registration_date;

-- Doctors by experience
SELECT *
FROM doctors
ORDER BY years_experience DESC;