-- Xom Data · Classify student academic performance
-- Problem: https://xomdata.com/practice/medium-case-124
-- Solved: 2026-08-03

SELECT
    full_name,
    student_code,
    ROUND(AVG(final_score), 2) AS avg_score,
    CASE
        WHEN AVG(final_score) >= 9 THEN 'Excellent'
        WHEN AVG(final_score) >= 8 THEN 'Good'
        WHEN AVG(final_score) >= 7 THEN 'Fair'
        WHEN AVG(final_score) >= 5 THEN 'Average'
        ELSE 'Poor'
    END AS grade,
    DENSE_RANK () OVER (ORDER BY AVG(final_score) DESC) AS class_rank
FROM students AS s
JOIN scores AS sc ON s.id = sc.student_id
GROUP BY sc.student_id
ORDER BY avg_score DESC, s.id ASC
LIMIT 20
