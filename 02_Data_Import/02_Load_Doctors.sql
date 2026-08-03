LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/doctors.csv'
INTO TABLE doctors
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@doctor_id,@first_name,@last_name,@specialization,@phone,@experience,@branch,@email)
SET
doctor_id = @doctor_id,
first_name = @first_name,
last_name = @last_name,
specialization = @specialization,
phone_number = @phone,
years_experience = @experience,
hospital_branch = @branch,
email = TRIM(REPLACE(@email,'\r',''));