-- Xom Data · Each customer's debut month
-- Problem: https://xomdata.com/practice/medium-cohort-003
-- Solved: 2026-12-22

SELECT
    customer_id,
    LEFT(MIN(order_date), 7) AS cohort_month
FROM orders
GROUP BY customer_id
ORDER BY cohort_month ASC, customer_id ASC
