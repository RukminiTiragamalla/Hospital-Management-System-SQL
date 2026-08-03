USE hospital_management_system;

-- ==========================================================
-- Module 05 : SQL Functions
-- File : 02_String_Functions.sql
-- Topic : String Functions
-- ==========================================================
-- CONCAT()--
SELECT
    patient_id,
    CONCAT(first_name,' ',last_name) AS Full_Name
FROM patients;
-- UPPER()--
SELECT
    patient_id,
    UPPER(first_name) AS First_Name
FROM patients;
-- LOWER()--
SELECT
    doctor_id,
    LOWER(email) AS Email
FROM doctors;
-- CHAR_LENGTH()--
SELECT
    patient_id,
    first_name,
    CHAR_LENGTH(first_name) AS Characters
FROM patients;
-- LEFT ()--
SELECT
    patient_id,
    insurance_provider,
    LEFT(insurance_provider,3) AS Prefix
FROM patients;
-- RIGHT() --
SELECT
    patient_id,
    insurance_number,
    RIGHT(insurance_number,4) AS Last_4_Digits
FROM patients;

-- SUBSTRING() --
SELECT
    patient_id,
    insurance_number,
    SUBSTRING(insurance_number,4,3) AS Insurance_Code
FROM patients;

-- TRIM()-- 

SELECT
    TRIM('     Hospital Management System     ') AS Result;
    
-- REPLACE() --

SELECT
    doctor_id,
    hospital_branch,
    REPLACE(hospital_branch,'Clinic','Center') AS Updated_Branch
FROM doctors;
-- REVERSE() --
SELECT
    patient_id,
    REVERSE(first_name) AS Reverse_Name
FROM patients;

-- FORMAT() --

SELECT
    bill_id,
    FORMAT(amount,2) AS Formatted_Amount
FROM billing;