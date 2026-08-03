use hospital_management_system;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/patients.csv'
INTO TABLE patients
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@patient_id,@first_name,@last_name,@gender,@dob,@contact,@address,
 @reg_date,@insurance_provider,@insurance_number,@email)
SET
patient_id = @patient_id,
first_name = @first_name,
last_name = @last_name,
gender = @gender,
date_of_birth = STR_TO_DATE(@dob,'%d-%m-%Y'),
contact_number = @contact,
address = @address,
registration_date = STR_TO_DATE(@reg_date,'%d-%m-%Y'),
insurance_provider = @insurance_provider,
insurance_number = @insurance_number,
email = TRIM(REPLACE(@email,'\r',''));