-- Xom Data · Monthly income and expense report
-- Problem: https://xomdata.com/practice/medium-groupby-080
-- Solved: 2026-08-18

WITH cte AS (
    SELECT
        strftime('%Y-%m', transaction_date) AS month,
        SUM(CASE WHEN type = 'Thu' THEN amount ELSE 0 END) AS total_income,
        SUM(CASE WHEN type = 'Chi' THEN amount ELSE 0 END) AS total_expense,
        SUM(CASE WHEN type = 'Thu' THEN amount ELSE 0 END) - SUM(CASE WHEN type = 'Chi' THEN amount ELSE 0 END) AS balance
    FROM transactions AS t
    GROUP BY strftime('%Y-%m', transaction_date)
)

SELECT
    *,
    SUM(balance) OVER (ORDER BY month ASC) AS cumulative_balance,
    CASE 
        WHEN total_income > total_expense THEN 'Surplus'
        WHEN total_income < total_expense THEN 'Deficit'
        ELSE 'Balanced'
    END AS status
FROM cte
GROUP BY month
ORDER BY month ASC
