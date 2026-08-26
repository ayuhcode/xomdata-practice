-- Xom Data · Retention rate by signup-month cohort
-- Problem: https://xomdata.com/practice/hard-cohort-001
-- Solved: 2026-08-26

SELECT
    strftime('%Y-%m', signup_date) AS signup_month,
    strftime('%Y-%m', active_date) AS active_month,
    COUNT(DISTINCT s.user_id) AS n_active
FROM signups AS s 
LEFT JOIN activity AS a ON s.user_id = a.user_id
WHERE strftime('%Y-%m', active_date) >= strftime('%Y-%m', signup_date)
GROUP BY strftime('%Y-%m', signup_date), strftime('%Y-%m', active_date)
ORDER BY signup_month, active_month ASC
