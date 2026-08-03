USE hospital_management_system;

-- ==========================================================
-- Module 07 : JOINS
-- File : 05_Self_Join.sql
-- Topic : SELF JOIN
-- ==========================================================
#Patients living in the same Address
SELECT
    CONCAT(p1.first_name,' ',p1.last_name) AS Patient_1,
    CONCAT(p2.first_name,' ',p2.last_name) AS Patient_2,
    p1.address
FROM patients p1
INNER JOIN patients p2
ON p1.address = p2.address
AND p1.patient_id < p2.patient_id;
#Doctors working in the Same Branch
SELECT
    CONCAT(d1.first_name,' ',d1.last_name) AS Doctor_1,
    CONCAT(d2.first_name,' ',d2.last_name) AS Doctor_2,
    d1.hospital_branch
FROM doctors d1
INNER JOIN doctors d2
ON d1.hospital_branch = d2.hospital_branch
AND d1.doctor_id < d2.doctor_id;
#Doctors working with same specialization
SELECT
    CONCAT(d1.first_name,' ',d1.last_name) AS Doctor_1,
    CONCAT(d2.first_name,' ',d2.last_name) AS Doctor_2,
    d1.specialization
FROM doctors d1
INNER JOIN doctors d2
ON d1.specialization = d2.specialization
AND d1.doctor_id < d2.doctor_id;

#PAtients born in Same Year
SELECT
    CONCAT(p1.first_name,' ',p1.last_name) AS Patient_1,
    CONCAT(p2.first_name,' ',p2.last_name) AS Patient_2,
    YEAR(p1.date_of_birth) AS Birth_Year
FROM patients p1
INNER JOIN patients p2
ON YEAR(p1.date_of_birth) = YEAR(p2.date_of_birth)
AND p1.patient_id < p2.patient_id;

#Doctors with Equal Experience
SELECT
    CONCAT(d1.first_name,' ',d1.last_name) AS Doctor_1,
    CONCAT(d2.first_name,' ',d2.last_name) AS Doctor_2,
    d1.years_experience
FROM doctors d1
INNER JOIN doctors d2
ON d1.years_experience = d2.years_experience
AND d1.doctor_id < d2.doctor_id;
## Patients with Same Gender
SELECT
    CONCAT(p1.first_name,' ',p1.last_name) AS Patient_1,
    CONCAT(p2.first_name,' ',p2.last_name) AS Patient_2,
    p1.gender
FROM patients p1
INNER JOIN patients p2
ON p1.gender = p2.gender
AND p1.patient_id < p2.patient_id;

#Doctors in same Branch with same specialization
SELECT
    CONCAT(d1.first_name,' ',d1.last_name) AS Doctor_1,
    CONCAT(d2.first_name,' ',d2.last_name) AS Doctor_2,
    d1.hospital_branch,
    d1.specialization
FROM doctors d1
INNER JOIN doctors d2
ON d1.hospital_branch = d2.hospital_branch
AND d1.specialization = d2.specialization
AND d1.doctor_id < d2.doctor_id;

## Patients Regisetred on the same date
SELECT
    CONCAT(p1.first_name,' ',p1.last_name) AS Patient_1,
    CONCAT(p2.first_name,' ',p2.last_name) AS Patient_2,
    p1.registration_date
FROM patients p1
INNER JOIN patients p2
ON p1.registration_date = p2.registration_date
AND p1.patient_id < p2.patient_id;