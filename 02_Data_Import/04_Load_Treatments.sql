LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/treatments.csv'
INTO TABLE treatments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@treatment_id,@appointment_id,@treatment_type,@description,
 @cost,@treatment_date)
 SET
treatment_id = @treatment_id,
appointment_id = @appointment_id,
treatment_type = @treatment_type,
description=@description,
treatment_date = STR_TO_DATE(@treatment_date,'%d-%m-%Y');

DESC treatments;