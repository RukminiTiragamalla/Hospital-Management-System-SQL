# Database Schema

## Patients

Primary Key

- patient_id

Columns

- first_name
- last_name
- gender
- date_of_birth
- contact_number
- address
- registration_date
- insurance_provider
- insurance_number
- email

---

## Doctors

Primary Key

- doctor_id

Columns

- first_name
- last_name
- specialization
- phone_number
- years_experience
- hospital_branch
- email

---

## Appointments

Primary Key

- appointment_id

Foreign Keys

- patient_id
- doctor_id

---

## Treatments

Primary Key

- treatment_id

Foreign Key

- appointment_id

---

## Billing

Primary Key

- bill_id

Foreign Keys

- patient_id
- treatment_id