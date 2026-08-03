USE hospital_management_system;

-- ==========================================================
-- Module 07 : JOINS
-- File : 04_Cross_Join.sql
-- Topic : CROSS JOIN
-- ==========================================================
#Query: Every Patient with Every Doctor
SELECT
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    d.doctor_id,
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name
FROM patients p
CROSS JOIN doctors d;

#Every Doctor With Every Treatment Type
SELECT DISTINCT
    CONCAT(d.first_name,' ',d.last_name) AS Doctor_Name,
    t.treatment_type
FROM doctors d
CROSS JOIN treatments t;

#Every Patient with Every Payment Method
SELECT DISTINCT
    CONCAT(p.first_name,' ',p.last_name) AS Patient_Name,
    b.payment_method
FROM patients p
CROSS JOIN billing b;

#Every Hospital Branch with EVery Specialization
SELECT DISTINCT
    d.hospital_branch,
    d.specialization
FROM doctors d
CROSS JOIN doctors d2;