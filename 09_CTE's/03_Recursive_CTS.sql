USE hospital_management_system;

-- ==========================================
-- Module 09 : CTEs
-- File : 03_Recursive_CTE.sql
-- ==========================================
#Query 1: Generate Numbers from 1 to 10
WITH RECURSIVE Numbers AS
(
    SELECT 1 AS num

    UNION ALL

    SELECT num + 1
    FROM Numbers
    WHERE num < 10
)

SELECT *
FROM Numbers;