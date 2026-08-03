USE hospital_management_system;

-- Display all patients
SELECT * FROM patients;

-- Display all doctors
SELECT * FROM doctors;

-- Display all appointments
SELECT * FROM appointments;

-- Display all treatments
SELECT * FROM treatments;

-- Display all billing records
SELECT * FROM billing;

-- Display patient names only
SELECT patient_id, first_name, last_name
FROM patients;

-- Display doctor names and specialization
SELECT doctor_id, first_name, last_name, specialization
FROM doctors;