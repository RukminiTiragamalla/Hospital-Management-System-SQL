USE hospital_management_system;

-- Purpose : Check data quality
-- ==========================================

-- Missing Patient Names
SELECT *
FROM patients
WHERE first_name IS NULL
   OR last_name IS NULL;

-- Invalid Gender Values
SELECT *
FROM patients
WHERE gender NOT IN ('M','F');

-- Missing Doctor Specialization
SELECT *
FROM doctors
WHERE specialization IS NULL;

-- Missing Appointment Status
SELECT *
FROM appointments
WHERE status IS NULL;

-- Negative Treatment Cost
SELECT *
FROM treatments
WHERE cost < 0;

-- Negative Bill Amount
SELECT *
FROM billing
WHERE amount < 0;

-- Bills with NULL Payment Status
SELECT *
FROM billing
WHERE payment_status IS NULL;