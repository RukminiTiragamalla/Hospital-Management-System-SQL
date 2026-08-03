USE hospital_management_system;

-- ==========================================
-- Module 10 : Window Functions
-- File : 03_LEAD_LAG.sql
-- ==========================================
#Query 1: Compare the Monthly Revenue with Previous Month
WITH MonthlyRevenue AS
(
    SELECT
        MONTH(appointment_date) AS month_no,
        MONTHNAME(appointment_date) AS month_name,
        SUM(b.amount) AS revenue
    FROM appointments a
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY
        MONTH(appointment_date),
        MONTHNAME(appointment_date)
)

SELECT
    month_name,
    revenue,
    LAG(revenue) OVER(
        ORDER BY month_no
    ) AS previous_month_revenue
FROM MonthlyRevenue;

WITH MonthlyRevenue AS
(
    SELECT
        MONTH(appointment_date) AS month_no,
        MONTHNAME(appointment_date) AS month_name,
        SUM(b.amount) AS revenue
    FROM appointments a
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY
        MONTH(appointment_date),
        MONTHNAME(appointment_date)
)
## Query 2: Compare Monthly Revenue with Next Month (LEAD)
WITH MonthlyRevenue AS
(
    SELECT
        MONTH(appointment_date) AS month_no,
        MONTHNAME(appointment_date) AS month_name,
        SUM(b.amount) AS revenue
    FROM appointments a
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY
        MONTH(appointment_date),
        MONTHNAME(appointment_date)
)

SELECT
    month_name,
    revenue,
    LEAD(revenue) OVER(
        ORDER BY month_no
    ) AS next_month_revenue
FROM MonthlyRevenue;

#Query : Revenue Growth Analysis
WITH MonthlyRevenue AS
(
    SELECT
        MONTH(appointment_date) AS month_no,
        MONTHNAME(appointment_date) AS month_name,
        SUM(b.amount) AS revenue
    FROM appointments a
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY
        MONTH(appointment_date),
        MONTHNAME(appointment_date)
)

SELECT
    month_name,
    revenue,
    LAG(revenue) OVER(
        ORDER BY month_no
    ) AS previous_revenue,
    revenue -
    LAG(revenue) OVER(
        ORDER BY month_no
    ) AS revenue_change
FROM MonthlyRevenue;