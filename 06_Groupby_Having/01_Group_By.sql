USE hospital_management_system;

-- ==========================================================
-- Module 06 : GROUP BY & HAVING
-- File : 01_GROUP_BY.sql
-- Topic : GROUP BY
-- ==========================================================
#Query 1: Count Patients by Gender
#Business Purpose
#Find the number of male and female patients.

SELECT
    gender,
    COUNT(*) AS Total_Patients
FROM patients
GROUP BY gender;

#Query 2: Patients by Insurance Provider
#Business Purpose
#Find how many patients are covered by each insurance company.

SELECT
    insurance_provider,
    COUNT(*) AS Total_Patients
FROM patients
GROUP BY insurance_provider;

#Query 3: Doctors by Specialization
#Business Purpose
#Know how many doctors belong to each department.

SELECT
    specialization,
    COUNT(*) AS Total_Doctors
FROM doctors
GROUP BY specialization;

#Query 4: Doctors by Hospital Branch
#Business Purpose

#Check doctor distribution across branches.

SELECT
    hospital_branch,
    COUNT(*) AS Total_Doctors
FROM doctors
GROUP BY hospital_branch;

#Query 5: Appointments by Status
#Business Purpose

#Monitor appointment workflow.

SELECT
    status,
    COUNT(*) AS Total_Appointments
FROM appointments
GROUP BY status;

#Query 6: Treatments by Treatment Type
#Business Purpose

#Identify the most frequently performed treatments.

SELECT
    treatment_type,
    COUNT(*) AS Total_Treatments
FROM treatments
GROUP BY treatment_type;

#Query 7: Average Treatment Cost by Treatment Type
#Business Purpose

#Compare average costs of different treatments.

SELECT
    treatment_type,
    AVG(cost) AS Average_Cost
FROM treatments
GROUP BY treatment_type;

#Query 8: Maximum Treatment Cost by Treatment Type
SELECT
    treatment_type,
    MAX(cost) AS Highest_Cost
FROM treatments
GROUP BY treatment_type;

#Query 9: Minimum Treatment Cost by Treatment Type
SELECT
    treatment_type,
    MIN(cost) AS Lowest_Cost
FROM treatments
GROUP BY treatment_type;

#Query 10: Total Treatment Cost by Treatment Type
SELECT
    treatment_type,
    SUM(cost) AS Total_Cost
FROM treatments
GROUP BY treatment_type;

#Query 11: Bills by Payment Status
#Business Purpose

#Track completed and pending payments.

SELECT
    payment_status,
    COUNT(*) AS Total_Bills
FROM billing
GROUP BY payment_status;

#Query 12: Revenue by Payment Status
#Business Purpose
#Compare revenue from paid and pending bills.

SELECT
    payment_status,
    SUM(amount) AS Total_Revenue
FROM billing
GROUP BY payment_status;

#Query 13: Bills by Payment Method
#Business Purpose

#Analyze customer payment preferences.

SELECT
    payment_method,
    COUNT(*) AS Total_Bills
FROM billing
GROUP BY payment_method;

#Query 14: Revenue by Payment Method
SELECT
    payment_method,
    SUM(amount) AS Total_Revenue
FROM billing
GROUP BY payment_method;

#Query 15: Average Bill Amount by Payment Method
SELECT
    payment_method,
    AVG(amount) AS Average_Bill
FROM billing
GROUP BY payment_method;