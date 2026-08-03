USE hospital_management_system;

-- ==========================================
-- Module 05 : SQL Functions
-- File : 01_Aggregate_Functions.sql
-- Topic : Aggregate Functions
-- ==========================================
#Query 1: Total Number of Patients
#Function: COUNT()
#Business Purpose: Find the total number of registered patients.

SELECT COUNT(*) AS Total_Patients
FROM patients;

#Query 2: Total Number of Doctors
#Business Purpose: Count doctors working in the hospital.

SELECT COUNT(*) AS Total_Doctors
FROM doctors;


#Query 3: Total Appointments
#Business Purpose: Count appointments booked.

SELECT COUNT(*) AS Total_Appointments
FROM appointments;

#Query 4: Total Treatments
#Business Purpose: Count treatments provided.

SELECT COUNT(*) AS Total_Treatments
FROM treatments;

#Query 5: Total Bills Generated
#Business Purpose: Count billing records.

SELECT COUNT(*) AS Total_Bills
FROM billing;

#Query 6: Total Revenue
#Function: SUM()
#Business Purpose: Calculate total hospital revenue.

SELECT SUM(amount) AS Total_Revenue
FROM billing;

#Query 7: Average Bill Amount
#Function: AVG()
#Business Purpose: Average amount billed per patient.

SELECT AVG(amount) AS Average_Bill
FROM billing;

#Query 8: Highest Bill Amount
#Function: MAX()
#Business Purpose: Find the highest bill.

SELECT MAX(amount) AS Highest_Bill
FROM billing;

#Query 9: Lowest Bill Amount
#Function: MIN()
#Business Purpose: Find the lowest bill.

SELECT MIN(amount) 
FROM billing;

#Query 10: Average Treatment Cost
SELECT AVG(cost) AS Average_Treatment_Cost
FROM treatments;

#Query 11: Highest Treatment Cost
SELECT MAX(cost) AS Highest_Treatment_Cost
FROM treatments;

#Query 12: Lowest Treatment Cost
SELECT MIN(cost) AS Lowest_Treatment_Cost
FROM treatments;

#Query 13: Total Treatment Cost
SELECT SUM(cost) AS Total_Treatment_Cost
FROM treatments;

#Query 14: Average Doctor Experience
SELECT AVG(years_experience) AS Average_Experience
FROM doctors;

#Query 15: Most Experienced Doctor
SELECT MAX(years_experience) AS Highest_Experience
FROM doctors;

#Query 16: Least Experienced Doctor
SELECT MIN(years_experience) AS Lowest_Experience
FROM doctors;

#Query 17: Patients with Insurance
#Business Purpose: Count insured patients.

SELECT COUNT(insurance_provider) AS Patients_With_Insurance
FROM patients;
#Query 18: Patients Without Insurance
SELECT COUNT(*) AS Patients_Without_Insurance
FROM patients
WHERE insurance_provider IS NULL;

#Query 19: Average Patient Age (MySQL)
#Business Purpose: Estimate the average age of registered patients.

SELECT AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())) AS Average_Age
FROM patients;

#Query 20: Number of Completed Appointments
SELECT COUNT(*) AS Completed_Appointments
FROM appointments
WHERE status = 'Completed';