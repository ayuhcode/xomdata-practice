-- Xom Data · Candidates not yet interviewed
-- Problem: https://xomdata.com/practice/medium-leftjoin-031
-- Solved: 2026-08-06

WITH cte AS (
    SELECT
        full_name,
        email,
        application_date,
        ROW_NUMBER() OVER (ORDER BY application_date, full_name ASC) AS queue_position
    FROM candidates AS c
    LEFT JOIN interviews AS i ON c.id = i.candidate_id
    WHERE candidate_id IS NULL
)

SELECT
    *,
    CASE
        WHEN queue_position = 1 THEN 0
        WHEN queue_position = (SELECT MAX(queue_position) FROM cte HAVING COUNT(*) > 1) THEN 100
        ELSE ROUND((((queue_position - 1) * 100.0) / (COUNT(*) OVER () - 1)), 2)
    END AS older_than_pct
FROM cte
GROUP BY full_name, email
ORDER BY queue_position ASC
