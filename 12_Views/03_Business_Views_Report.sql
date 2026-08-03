USE hospital_management_system;

-- ==========================================
-- Module 12 : Views
-- File : 03_Business_Views.sql
-- ==========================================
# View1 : Executive Dashboard
CREATE VIEW vw_executive_dashboard AS

SELECT
    COUNT(DISTINCT p.patient_id) AS total_patients,
    COUNT(DISTINCT d.doctor_id) AS total_doctors,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    SUM(b.amount) AS total_revenue,
    AVG(b.amount) AS average_bill

FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN doctors d
    ON a.doctor_id = d.doctor_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
JOIN billing b
    ON t.treatment_id = b.treatment_id;
SELECT * FROM vw_executive_dashboard;

#View 2: Monthly Revenue
CREATE VIEW vw_monthly_revenue AS

SELECT
    YEAR(a.appointment_date) AS year,
    MONTH(a.appointment_date) AS month_no,
    MONTHNAME(a.appointment_date) AS month_name,
    SUM(b.amount) AS revenue

FROM appointments a
JOIN treatments t
    ON a.appointment_id = t.appointment_id
JOIN billing b
    ON t.treatment_id = b.treatment_id

GROUP BY
    YEAR(a.appointment_date),
    MONTH(a.appointment_date),
    MONTHNAME(a.appointment_date);
SELECT *
FROM vw_monthly_revenue
ORDER BY year, month_no;

#View : Pending Payments
CREATE VIEW vw_pending_payments AS

SELECT
    b.bill_id,
    p.patient_id,
    CONCAT(p.first_name,' ',p.last_name) AS patient_name,
    b.amount,
    b.payment_status

FROM billing b
JOIN treatments t
    ON b.treatment_id = t.treatment_id
JOIN appointments a
    ON t.appointment_id = a.appointment_id
JOIN patients p
    ON a.patient_id = p.patient_id

WHERE b.payment_status = 'Pending';
SELECT *
FROM vw_pending_payments;

#View: Department Performance
CREATE VIEW vw_department_performance AS

SELECT
    d.specialization,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    SUM(b.amount) AS total_revenue,
    AVG(b.amount) AS average_bill

FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
JOIN billing b
    ON t.treatment_id = b.treatment_id

GROUP BY d.specialization;
SELECT *
FROM vw_department_performance
ORDER BY total_revenue DESC;

#View : Hospital KPI Dashboard
CREATE VIEW vw_hospital_kpi AS

SELECT

    (SELECT COUNT(*) FROM patients) AS total_patients,

    (SELECT COUNT(*) FROM doctors) AS total_doctors,

    (SELECT COUNT(*) FROM appointments) AS total_appointments,

    (SELECT COUNT(*) FROM treatments) AS total_treatments,

    (SELECT SUM(amount) FROM billing) AS total_revenue,

    (SELECT AVG(amount) FROM billing) AS average_bill,

    (SELECT MAX(amount) FROM billing) AS highest_bill;
SELECT *
FROM vw_hospital_kpi;