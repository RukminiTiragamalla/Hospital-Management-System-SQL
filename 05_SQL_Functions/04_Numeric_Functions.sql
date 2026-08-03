USE hospital_management_system;

-- ==========================================================
-- Module 05 : SQL Functions
-- File : 04_Numeric_Functions.sql
-- Topic : Numeric Functions
-- ==========================================================
-- ROUND() --
SELECT
    bill_id,
    amount,
    ROUND(amount,2) AS Rounded_Amount
FROM billing;
-- CEIL() --
SELECT
    bill_id,
    amount,
    CEIL(amount) AS Ceiling_Amount
FROM billing;

-- FLOOR() --
SELECT
    treatment_id,
    cost,
    FLOOR(cost) AS Floor_Cost
FROM treatments;

-- MOD() --
SELECT
    bill_id,
    amount,
    ABS(amount - 5000) AS Difference_From_5000
FROM billing;

-- TRUNCATE()--
SELECT
    bill_id,
    amount,
    TRUNCATE(amount,0) AS Truncated_Amount
FROM billing;