SELECT *
FROM patients
WHERE insurance_provider IS NULL;

SELECT *
FROM billing
WHERE payment_method IS NULL;