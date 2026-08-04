-- Xom Data · Transaction count and amount by month
-- Problem: https://xomdata.com/practice/medium-datefunction-045
-- Solved: 2026-08-04

SELECT
    strftime('%Y-%m', transaction_date) AS month,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_amount,
     SUM(amount) - LAG(SUM(amount), 1) OVER (ORDER BY strftime('%Y-%m', transaction_date) ASC) AS mom_delta
FROM transactions 
GROUP BY strftime('%Y-%m', transaction_date)
ORDER BY strftime('%Y-%m', transaction_date) ASC
