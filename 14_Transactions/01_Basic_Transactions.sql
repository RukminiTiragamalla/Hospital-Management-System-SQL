USE hospital_management_system;

-- ==========================================
-- Module 14 : Transactions
-- File : 01_Basic_Transaction.sql
-- ==========================================
# Update The Billing Status
START TRANSACTION;

UPDATE billing
SET payment_status = 'Paid'
WHERE bill_id = 'B001';

COMMIT;

#Insert a New Patient
START TRANSACTION;

INSERT INTO patients
(
    patient_id,
    first_name,
    last_name,
    gender,
    date_of_birth,
    contact_number,
    address,
    registration_date,
    insurance_provider,
    insurance_number,
    email
)
VALUES
(
    'P051',
    'Rahul',
    'Sharma',
    'M',
    '1998-05-10',
    '9876543210',
    'Hyderabad',
    CURDATE(),
    'Star Health',
    'INS051',
    'rahul.sharma@mail.com'
);

COMMIT;

SELECT *
FROM patients
WHERE patient_id = 'P051';