# Importing Billing.csv

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/billing.csv'
INTO TABLE appointments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@bill_id,@patient_id,@treatment,@bill_date,
 @amount,@payment_method,@payment_status)
SET
bill_id = @bill_id,
patient_id = @patient_id,
treatment_id = @treatment_id,
bill_date = STR_TO_DATE(@bill_date,'%d-%m-%Y'),
amount = @amount,
payment_method = @payment_method,
payment_status = TRIM(REPLACE(@payment_status,'\r',''));

 DESC billing;