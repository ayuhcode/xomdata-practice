-- Xom Data · Summary of issues to handle
-- Problem: https://xomdata.com/practice/medium-union-175
-- Solved: 2026-08-04

WITH cte AS (
    SELECT
        CASE WHEN status = 'Pending' THEN 'Complaint' ELSE 'Complaint' END AS type,
        COUNT(CASE WHEN status = 'Pending' THEN 1 END) AS quantity
    FROM complaints
    UNION ALL
    SELECT
        CASE WHEN status = 'Cancelled' THEN 'Cancelled Order' ELSE 'Cancelled Order' END AS type,
        COUNT(CASE WHEN status = 'Cancelled' THEN 1 END) AS quantity
    FROM orders    
    UNION ALL
    SELECT
        CASE WHEN status = 'Out of Stock' THEN 'Out of Stock Product' ELSE 'Out of Stock Product' END AS type,
        COUNT(CASE WHEN status = 'Out of Stock' THEN 1 END) AS quantity
    FROM products   
),

cte2 AS (
    SELECT
        *,
        ROUND(quantity * 100.0 / (SELECT SUM(quantity) FROM cte), 2) AS pct_of_total,
        RANK() OVER (ORDER BY quantity DESC) AS rank_pos
    FROM cte
)

SELECT
    *,
    ROUND(SUM(quantity * 100.0 / (SELECT SUM(quantity) FROM cte)) OVER (ORDER BY rank_pos ASC, type ASC), 2) AS cumulative_pct
FROM cte2
ORDER BY rank_pos, type ASC
