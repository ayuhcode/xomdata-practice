-- Xom Data · Instructor teaching load
-- Problem: https://xomdata.com/practice/medium-join-029
-- Solved: 2026-08-23

WITH cte AS (
    SELECT
        full_name,
        academic_degree,
        COUNT(name) AS subjects_taught,
        RANK() OVER (ORDER BY COUNT(name) DESC) AS workload_rank,
        SUM(COUNT(name)) OVER (ORDER BY COUNT(name) DESC, full_name ASC) AS cumulative_subjects
    FROM lecturers AS l
    JOIN subjects AS s ON l.id = s.lecturer_id
    GROUP BY full_name, academic_degree
)

SELECT * FROM cte
ORDER BY workload_rank ASC, full_name ASC
