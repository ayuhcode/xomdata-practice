-- Xom Data · Revenue from delivered orders
-- Problem: https://xomdata.com/practice/easy-sum-001
-- Solved: 2026-08-02

SELECT
    SUM(total_amount) AS total_revenue
FROM orders
WHERE status = 'Delivered'
