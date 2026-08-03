USE hospital_management_system;

-- ==========================================
-- Module 11 : Stored Procedures
-- File : 02_Procedure_With_IN_Parameters.sql
-- ==========================================
# Procedure 1: Get Patient Details by Patient ID
DELIMITER $$
CREATE PROCEDURE get_patient_details 
(
  IN p_patient_id VARCHAR(5)
)
BEGIN 
      SELECT *
      FROM patients p
      WHERE p.patient_id=p_patient_id;
END $$
DELIMITER ;
CALL get_patient_details('p001')

#query:Procedure 2: Get Doctor Details by Specialization
DELIMITER $$
CREATE PROCEDURE get_doctor_inf
(
   IN s_specialization VARCHAR(20)
) 
BEGIN 
      SELECT d.doctor_id,
             CONCAT(d.first_name,'-',d.last_name) AS Doctor_Name,
             d.specialization,
             d.years_experience,
             d.email
      FROM doctors d
      WHERE d.specialization=s_specialization;
END $$
DELIMITER ;
CALL get_doctor_inf('Cardiology');