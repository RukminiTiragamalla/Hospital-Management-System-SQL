USE hospital_management_system;

-- ==========================================
-- Module 16 : Triggers
-- File : 01_Basic_Triggers.sql
-- ==========================================
#Triggers 1: BEFORE INSERT
DELIMITER $$

CREATE TRIGGER trg_validate_treatment_cost
BEFORE INSERT
ON treatments
FOR EACH ROW
BEGIN
    IF NEW.cost < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Treatment cost cannot be negative';
    END IF;
END$$

DELIMITER ;

INSERT INTO treatments
VALUES
(
'T301',
'A001',
'Consultation',
'General Checkup',
-500,
CURDATE()
);

#Trigger 2: BEFORE UPDATE
DELIMITER $$

CREATE TRIGGER trg_validate_bill_amount
BEFORE UPDATE
ON billing
FOR EACH ROW
BEGIN
    IF NEW.amount < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Bill amount cannot be negative';
    END IF;
END$$

DELIMITER ;

UPDATE billing
SET amount = -1000
WHERE bill_id = 'B001';

#Trigger 3 : AFTER INSERT
#Business Requirement

#Whenever a new patient is registered, automatically display a confirmation message.
CREATE TABLE patient_logs
(
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(10),
    message VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE TRIGGER trg_patient_registration
AFTER INSERT
ON patients
FOR EACH ROW
BEGIN
    INSERT INTO patient_logs
    (
        patient_id,
        message
    )
    VALUES
    (
        NEW.patient_id,
        CONCAT('Patient ', NEW.first_name, ' registered successfully.')
    );
END$$

DELIMITER ;

INSERT INTO patients
VALUES
(
'P101',
'Ravi',
'Kumar',
'M',
'1998-05-12',
'9876543210',
'Hyderabad',
CURDATE(),
'Star Health',
'INS101',
'ravi@gmail.com'
);

SELECT *
FROM patient_logs;