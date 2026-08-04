-- Xom Data · High-rated sellers with many orders
-- Problem: https://xomdata.com/practice/medium-having-019
-- Solved: 2026-08-04

SELECT
    store_name,
    reputation_score,
    COUNT(o.id) AS order_count,
    DENSE_RANK() OVER (ORDER BY COUNT(o.id) DESC) AS rank_by_orders,
    SUM(COUNT(o.id)) OVER (ORDER BY COUNT(o.id) DESC, store_name ASC) AS cumulative_orders
FROM sellers AS s 
JOIN orders AS o ON s.id = o.seller_id
GROUP BY s.id
HAVING reputation_score >= 4.5 AND COUNT(o.id) >= 3
ORDER BY rank_by_orders ASC, store_name ASC
