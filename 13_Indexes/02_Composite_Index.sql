USE hospital_management_system;

-- ==========================================
-- Module 13 : Indexes
-- File : 02_Composite_Index.sql
-- ==========================================
#Composite Index 1: Doctor and Appointment Date
CREATE INDEX idx_doctor_date
ON appointments(doctor_id, appointment_date);

SELECT *
FROM appointments
WHERE doctor_id = 'D001'
AND appointment_date = '2025-06-15';

#Composite Index : Payment Status and Amount
CREATE INDEX idx_payment_amount
ON billing(payment_status, amount);

SELECT *
FROM billing
WHERE payment_status = 'Pending'
AND amount > 5000;