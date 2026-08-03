USE hospital_management_system;

-- ==========================================
-- Module 10 : Window Functions
-- File : 05_RUNNING_TOTAL_MOVING_AVERAGE.sql
-- ==========================================
#Query: Monthly Running Revenue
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
    SUM(revenue) OVER(
        ORDER BY month_no
    ) AS running_revenue
FROM MonthlyRevenue;

#Query : 3-Month Moving Average Revenue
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
    ROUND(
        AVG(revenue)
        OVER(
            ORDER BY month_no
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS moving_average
FROM MonthlyRevenue;

#Query 4: Running Revenue by Hospital Branch
WITH BranchRevenue AS
(
    SELECT
        d.hospital_branch,
        MONTH(a.appointment_date) AS month_no,
        MONTHNAME(a.appointment_date) AS month_name,
        SUM(b.amount) AS revenue
    FROM doctors d
    JOIN appointments a
        ON d.doctor_id = a.doctor_id
    JOIN treatments t
        ON a.appointment_id = t.appointment_id
    JOIN billing b
        ON t.treatment_id = b.treatment_id
    GROUP BY
        d.hospital_branch,
        MONTH(a.appointment_date),
        MONTHNAME(a.appointment_date)
)

SELECT
    hospital_branch,
    month_name,
    revenue,
    SUM(revenue)
    OVER(
        PARTITION BY hospital_branch
        ORDER BY month_no
    ) AS running_branch_revenue
FROM BranchRevenue;

#Query: Executive Revenue Trend Report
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

    SUM(revenue)
    OVER(
        ORDER BY month_no
    ) AS running_total,

    ROUND(
        AVG(revenue)
        OVER(
            ORDER BY month_no
            ROWS BETWEEN 2 PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS moving_average

FROM MonthlyRevenue;