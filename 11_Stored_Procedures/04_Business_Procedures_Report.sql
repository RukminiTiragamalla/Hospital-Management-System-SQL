USE hospital_management_system;

-- ==========================================
-- Module 11 : Stored Procedures
-- File : 05_Business_Procedures.sql
-- ==========================================
#Procedure: Get Patient Treatment History
DELIMITER $$

CREATE PROCEDURE GetPatientTreatmentHistory
(
    IN p_patient_id VARCHAR(5)
)
BEGIN

    SELECT
        p.patient_id,
        CONCAT(p.first_name,' ',p.last_name) AS patient_name,
        a.appointment_date,
        t.treatment_type,
        t.cost,
        b.amount,
        b.payment_status

    FROM patients p
    JOIN appointments a
        ON p.patient_id=a.patient_id
    JOIN treatments t
        ON a.appointment_id=t.appointment_id
    JOIN billing b
        ON t.treatment_id=b.treatment_id

    WHERE p.patient_id=p_patient_id
    ORDER BY a.appointment_date DESC;

END $$

Delimiter ;
#Procedure: Hospital Executive Dashboard
DELIMITER $$

CREATE PROCEDURE HospitalExecutiveDashboard()
BEGIN

    SELECT
        (SELECT COUNT(*) FROM patients) AS total_patients,
        (SELECT COUNT(*) FROM doctors) AS total_doctors,
        (SELECT COUNT(*) FROM appointments) AS total_appointments,
        (SELECT COUNT(*) FROM treatments) AS total_treatments,
        (SELECT SUM(amount) FROM billing) AS total_revenue,
        (SELECT AVG(amount) FROM billing) AS average_bill;

END $$

DELIMITER ;
CALL HospitalExecutiveDashboard();