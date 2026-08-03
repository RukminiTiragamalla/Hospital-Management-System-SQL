LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/appointments.csv'
INTO TABLE appointments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@appointment_id,@patient_id,@doctor_id,@appointment_date,
 @appointment_time,@reason,@status)
SET
appointment_id = @appointment_id,
patient_id = @patient_id,
doctor_id = @doctor_id,
appointment_date = STR_TO_DATE(@appointment_date,'%d-%m-%Y'),
appointment_time = @appointment_time,
reason_for_visit = @reason,
status = TRIM(REPLACE(@status,'\r',''));