USE hospital_management_system;

-- ==========================================
-- Module 11 : Stored Procedures
-- File : 03_Procedure_With_OUT_Parameters.sql
-- ==========================================

#Query:Procedure 1: Get Total Number of Patients
DELIMITER $$

CREATE PROCEDURE GetTotalPatients
(
    OUT total_patients INT
)
BEGIN

    SELECT COUNT(*)
    INTO total_patients
    FROM patients;

END $$

DELIMITER ;
CALL GetTotalPatients(@total);

SELECT @total AS Total_Patients;

#Procedure 2: Get Total Revenue
DELIMITER $$

CREATE PROCEDURE GetTotalRevenue
(
    OUT total_revenue DECIMAL(12,2)
)
BEGIN

    SELECT SUM(amount)
    INTO total_revenue
    FROM billing;

END $$

DELIMITER ;

CALL GetTotalRevenue(@revenue);

SELECT @revenue AS Total_Revenue;
