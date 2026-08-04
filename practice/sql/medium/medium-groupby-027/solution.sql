-- Xom Data · Average score per subject
-- Problem: https://xomdata.com/practice/medium-groupby-027
-- Solved: 2026-08-04

SELECT
    subject_name,
    credits,
    COUNT(g.id) AS student_count,
    ROUND(AVG(final_score), 2) AS avg_score,
    IFNULL(ROUND(COUNT(CASE WHEN final_score >= 5 THEN 1 END) * 100.0 / COUNT(g.id), 2), 0) AS pass_rate,
    RANK() OVER (ORDER BY AVG(final_score) DESC) AS rank_by_avg,
    NTILE(4) OVER (ORDER BY AVG(final_score) DESC, subject_name ASC) AS difficulty_quartile
FROM subjects AS s 
JOIN grades AS g ON s.id = g.subject_id
GROUP BY subject_name
ORDER BY rank_by_avg ASC, subject_name ASC
