use hospital_management_system;
CREATE TABLE patients (
    patient_id VARCHAR(5) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender CHAR(1) NOT NULL CHECK (gender IN ('M', 'F')),
    date_of_birth DATE NOT NULL,
    contact_number VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL,
    registration_date DATE NOT NULL,
    insurance_provider VARCHAR(100),
    insurance_number VARCHAR(20) UNIQUE,
    email VARCHAR(100) UNIQUE
);
DESC patients;

CREATE TABLE doctors (
    doctor_id VARCHAR(5) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL,
    years_experience INT NOT NULL,
    hospital_branch VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);
DESC doctors;

CREATE TABLE appointments (
    appointment_id VARCHAR(5) PRIMARY KEY,
    patient_id VARCHAR(5) NOT NULL,
    doctor_id VARCHAR(5) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    reason_for_visit VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
);
DESC appointments;


CREATE TABLE treatments (
    treatment_id VARCHAR(5) PRIMARY KEY,
    appointment_id VARCHAR(5) NOT NULL,
    treatment_type VARCHAR(50) NOT NULL,
    description VARCHAR(100) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    treatment_date DATE NOT NULL,

    CONSTRAINT fk_appointment
        FOREIGN KEY (appointment_id)
        REFERENCES appointments(appointment_id)
);
 DESC treatments;
 
 CREATE TABLE billing (
    bill_id VARCHAR(5) PRIMARY KEY,
    patient_id VARCHAR(5) NOT NULL,
    treatment_id VARCHAR(5) NOT NULL,
    bill_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_bill_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_bill_treatment
        FOREIGN KEY (treatment_id)
        REFERENCES treatments(treatment_id)
);
DESC billing;
 