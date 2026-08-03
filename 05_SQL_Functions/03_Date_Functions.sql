USE hospital_management_system;

-- ==========================================================
-- Module 05 : SQL Functions
-- File : 03_Date_Functions.sql
-- Topic : Date Functions
-- ==========================================================

SELECT CURDATE() AS Today_Date;
SELECT NOW() AS Current_Date_Time;
SELECT CURRENT_TIME() AS Current_Time;
-- YEAR() --
SELECT
    patient_id,
    registration_date,
    YEAR(registration_date) AS Registration_Year
FROM patients;

-- MONTH() --
SELECT
    patient_id,
    registration_date,
    MONTH(registration_date) AS Registration_Month
FROM patients;

-- MONTHNAME()--

SELECT
    patient_id,
    registration_date,
    MONTHNAME(registration_date) AS Month_Name
FROM patients;

-- DATEDIFF()--
SELECT
    patient_id,
    registration_date,
    DATEDIFF(CURDATE(), registration_date) AS Days_Since_Registration
FROM patients;
-- TIMESTAMPDIFF() --
SELECT
    patient_id,
    CONCAT(first_name,' ',last_name) AS Patient_Name,
    date_of_birth,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS Age
FROM patients;

-- DATEADD()--
SELECT
    patient_id,
    registration_date,
    DATE_ADD(registration_date, INTERVAL 30 DAY) AS Follow_Up_Date
FROM patients;

-- DATE_SUB()--
SELECT
    patient_id,
    registration_date,
    DATE_SUB(registration_date, INTERVAL 30 DAY) AS Previous_Date
FROM patients;

-- DATE_FORMAT()--
SELECT
    patient_id,
    DATE_FORMAT(registration_date,'%d-%M-%Y') AS Formatted_Date
FROM patients;

-- EXTRACT() --
SELECT
    patient_id,
    registration_date,
    EXTRACT(YEAR FROM registration_date) AS Year
FROM patients;
-- DATEDIFF()--
SELECT
    appointment_id,
    appointment_date,
    DATEDIFF(appointment_date, CURDATE()) AS Days_To_Appointment
FROM appointments;