USE hospital_management_system;

-- ==========================================
-- Module 14 : Transactions
-- File : 03_Savepoint.sql
-- ==========================================
START TRANSACTION;

UPDATE billing
SET payment_status = 'Paid'
WHERE bill_id = 'B001';

SAVEPOINT sp_bill;

UPDATE billing
SET payment_status = 'Paid'
WHERE bill_id = 'B002';

ROLLBACK TO sp_bill;

COMMIT;
# Release Save Point
START TRANSACTION;

UPDATE billing
SET payment_status='Paid'
WHERE bill_id='B003';

SAVEPOINT sp_payment;

UPDATE billing
SET payment_status='Paid'
WHERE bill_id='B004';

RELEASE SAVEPOINT sp_payment;

COMMIT;