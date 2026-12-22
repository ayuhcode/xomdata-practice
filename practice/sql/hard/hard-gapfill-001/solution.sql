-- Xom Data · Daily revenue including zero-sale days
-- Problem: https://xomdata.com/practice/hard-gapfill-001
-- Solved: 2026-12-22

WITH RECURSIVE dateends AS (
SELECT
    MIN(date)::DATE mindate,
    MAX(date)::DATE maxdate
FROM daily_revenue
),

datetable AS (
    SELECT mindate datefield
    FROM dateends
    UNION ALL
    SELECT datefield + 1
    FROM datetable dt
    JOIN dateends de ON dt.datefield < de.maxdate 
)

SELECT
    dt.datefield AS date,
    COALESCE(SUM(amount), 0) AS revenue
FROM datetable dt
LEFT JOIN daily_revenue dr ON dt.datefield = dr.date::DATE
GROUP BY dt.datefield
ORDER BY dt.datefield ASC
