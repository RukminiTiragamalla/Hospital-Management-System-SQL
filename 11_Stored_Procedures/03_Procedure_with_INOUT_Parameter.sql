USE hospital_management_system;

-- ==========================================
-- Module 11 : Stored Procedures
-- File : 04_Procedure_With_INOUT_Parameters.sql
-- ==========================================
#Procedure 1: Increase Bill Amount by 10%
DELIMITER $$

CREATE PROCEDURE IncreaseBillAmount
(
    INOUT bill_amount DECIMAL(10,2)
)
BEGIN

    SET bill_amount = bill_amount * 1.10;

END $$

DELIMITER ;

SET @amount = 5000;

CALL IncreaseBillAmount(@amount);

SELECT @amount AS Updated_Bill;

#Apply the Discount
DELIMITER $$

CREATE PROCEDURE ApplyDiscount
(
    INOUT bill_amount DECIMAL(10,2)
)
BEGIN

    SET bill_amount = bill_amount * 0.95;

END $$

DELIMITER ;
SET @bill = 8000;

CALL ApplyDiscount(@bill);

SELECT @bill AS Discounted_Bill;