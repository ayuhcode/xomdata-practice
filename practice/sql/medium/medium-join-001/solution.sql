-- Xom Data · Customer spending per order
-- Problem: https://xomdata.com/practice/medium-join-001
-- Solved: 2026-08-04

SELECT
    full_name,
    COUNT(o.id) AS order_count,
    SUM(total_amount) AS total_spending,
    IFNULL(AVG(total_amount), 0) AS avg_order_value,
    ROW_NUMBER() OVER (ORDER BY SUM(total_amount) DESC, full_name ASC) AS spending_rank
FROM customers AS c 
JOIN orders AS o ON c.id = o.customer_id
GROUP BY c.id
ORDER BY spending_rank ASC
