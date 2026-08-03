use hospital_management_system;
#Business Transaction 1 : Register a New Patient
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
    '1998-05-12',
    '9876543210',
    'Hyderabad',
    CURDATE(),
    'Star Health',
    'INS051',
    'rahul@gmail.com'
);

COMMIT;

#Book an Appointment
START TRANSACTION;

INSERT INTO appointments
(
    appointment_id,
    patient_id,
    doctor_id,
    appointment_date,
    appointment_time,
    reason_for_visit,
    status
)
VALUES
(
    'A201',
    'P051',
    'D001',
    CURDATE(),
    '10:30:00',
    'General Checkup',
    'Scheduled'
);

COMMIT;

SELECT *
FROM appointments
WHERE appointment_id='A201';

#Transaction 3: Add Treatment
START TRANSACTION;

INSERT INTO treatments
(
    treatment_id,
    appointment_id,
    treatment_type,
    description,
    cost,
    treatment_date
)
VALUES
(
    'T201',
    'A201',
    'General Checkup',
    'Routine health examination',
    500.00,
    CURDATE()
);

COMMIT;

SELECT *
FROM treatments
WHERE treatment_id='T201';

#Transaction: Generate the bill
START TRANSACTION;

INSERT INTO billing
(
    bill_id,
    patient_id,
    treatment_id,
    bill_date,
    amount,
    payment_method,
    payment_status
)
VALUES
(
    'B201',
    'P051',
    'T201',
    CURDATE(),
    500.00,
    'Cash',
    'Pending'
);

COMMIT;

UPDATE billing
SET payment_status='Paid'
WHERE bill_id<>'B201';

