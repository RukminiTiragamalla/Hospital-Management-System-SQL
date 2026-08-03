USE hospital_management_system;

-- ==========================================================
-- Module 06 : GROUP BY & HAVING
-- File : 02_HAVING.sql
-- Topic : HAVING
-- ==========================================================
#Query 1: Insurance Providers with More Than 10 Patients
#Business Purpose
#Identify popular insurance providers.

SELECT
    insurance_provider,
    COUNT(*) AS Total_Patients
FROM patients
GROUP BY insurance_provider
HAVING COUNT(*) > 10;
#Query 2: Specializations Having More Than 2 Doctors
SELECT
    specialization,
    COUNT(*) AS Total_Doctors
FROM doctors
GROUP BY specialization
HAVING COUNT(*) > 2;
#Query 3: Hospital Branches Having More Than 3 Doctors
SELECT
    hospital_branch,
    COUNT(*) AS Total_Doctors
FROM doctors
GROUP BY hospital_branch
HAVING COUNT(*) > 3;
#Query 4: Treatment Types with Average Cost Greater Than 5000
SELECT
    treatment_type,
    AVG(cost) AS Average_Cost
FROM treatments
GROUP BY treatment_type
HAVING AVG(cost) > 5000;
#Query 5: Treatment Types with Total Cost Greater Than 20000
SELECT
    treatment_type,
    SUM(cost) AS Total_Cost
FROM treatments
GROUP BY treatment_type
HAVING SUM(cost) > 20000;
#Query 6: Payment Methods with Revenue Greater Than 10000
SELECT
    payment_method,
    SUM(amount) AS Total_Revenue
FROM billing
GROUP BY payment_method
HAVING SUM(amount) > 10000;
#Query 7: Payment Status Having More Than 50 Bills
SELECT
    payment_status,
    COUNT(*) AS Total_Bills
FROM billing
GROUP BY payment_status
HAVING COUNT(*) > 50;
#Query 8: Registration Years with More Than 10 Patients
SELECT
    YEAR(registration_date) AS Registration_Year,
    COUNT(*) AS Total_Patients
FROM patients
GROUP BY YEAR(registration_date)
HAVING COUNT(*) > 10;
#Query 9: Registration Months with More Than 3 Patients
SELECT
    MONTHNAME(registration_date) AS Registration_Month,
    COUNT(*) AS Total_Patients
FROM patients
GROUP BY MONTH(registration_date),
         MONTHNAME(registration_date)
HAVING COUNT(*) > 3
ORDER BY MONTH(registration_date);
#Query 10: Doctor Branches with Average Experience Greater Than 15 Years
SELECT
    hospital_branch,
    AVG(years_experience) AS Average_Experience
FROM doctors
GROUP BY hospital_branch
HAVING AVG(years_experience) > 15;
#Query 11: Treatment Types with Maximum Cost Greater Than 9000
SELECT
    treatment_type,
    MAX(cost) AS Highest_Cost
FROM treatments
GROUP BY treatment_type
HAVING MAX(cost) > 9000;
#Query 12: Treatment Types with Minimum Cost Less Than 1000
SELECT
    treatment_type,
    MIN(cost) AS Lowest_Cost
FROM treatments
GROUP BY treatment_type
HAVING MIN(cost) < 1000;
#Query 13: Insurance Providers Having More Than 5 Patients
SELECT
    insurance_provider,
    COUNT(*) AS Total_Patients
FROM patients
GROUP BY insurance_provider
HAVING COUNT(*) > 5;
#Query 14: Payment Methods with Average Bill Greater Than 4000
SELECT
    payment_method,
    AVG(amount) AS Average_Bill
FROM billing
GROUP BY payment_method
HAVING AVG(amount) > 4000;
#Query 15: Doctor Specializations with Average Experience Greater Than 20 Years
SELECT
    specialization,
    AVG(years_experience) AS Average_Experience
FROM doctors
GROUP BY specialization
HAVING AVG(years_experience) > 20;
#Query 16: Branches with Maximum Experience Greater Than 25 Years
SELECT
    hospital_branch,
    MAX(years_experience) AS Highest_Experience
FROM doctors
GROUP BY hospital_branch
HAVING MAX(years_experience) > 25;
#Query 17: Branches with Minimum Experience Greater Than 10 Years
SELECT
    hospital_branch,
    MIN(years_experience) AS Lowest_Experience
FROM doctors
GROUP BY hospital_branch
HAVING MIN(years_experience) > 10;
#Query 18: Treatment Types Having More Than 20 Treatments
SELECT
    treatment_type,
    COUNT(*) AS Total_Treatments
FROM treatments
GROUP BY treatment_type
HAVING COUNT(*) > 20;
#Query 19: Payment Status with Revenue Greater Than 50000
SELECT
    payment_status,
    SUM(amount) AS Total_Revenue
FROM billing
GROUP BY payment_status
HAVING SUM(amount) > 50000;
#Query 20: Registration Years with Average Patient Age Greater Than 40
SELECT
    YEAR(registration_date) AS Registration_Year,
    AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())) AS Average_Age
FROM patients
GROUP BY YEAR(registration_date)
HAVING AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())) > 40;