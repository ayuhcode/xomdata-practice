-- Xom Data · Customers who ever bought skincare
-- Problem: https://xomdata.com/practice/easy-join-006
-- Solved: 2026-12-20

-- Write your SQL here
SELECT DISTINCT customer_name FROM customers c
JOIN purchases p ON c.id = p.customer_id
WHERE category = 'Skincare'
