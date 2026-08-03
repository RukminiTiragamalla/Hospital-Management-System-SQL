-- Female patients
SELECT *
FROM patients
WHERE gender='F';

-- Doctors with more than 15 years experience
SELECT *
FROM doctors
WHERE years_experience > 15;

-- Paid bills
SELECT *
FROM billing
WHERE payment_status='Paid';