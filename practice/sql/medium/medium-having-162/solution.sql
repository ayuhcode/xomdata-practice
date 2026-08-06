-- Xom Data · Suppliers that deliver late frequently
-- Problem: https://xomdata.com/practice/medium-having-162
-- Solved: 2026-08-06

WITH cte AS (
    SELECT
        supplier_name,
        material_type,
        COUNT(po.id) AS purchase_count,
        SUM(total_value) AS total_purchase_value,
        ROUND(AVG(JULIANDAY(actual_receipt) - JULIANDAY(expected_receipt)), 2) AS avg_late_days,
        ROUND(COUNT(CASE WHEN JULIANDAY(actual_receipt) <= JULIANDAY(expected_receipt) THEN 1 END) * 100.0 / COUNT(po.id), 2) AS on_time_rate,
        RANK() OVER (ORDER BY AVG(JULIANDAY(actual_receipt) - JULIANDAY(expected_receipt)) DESC) AS late_rank,
        NTILE(4) OVER (ORDER BY AVG(JULIANDAY(actual_receipt) - JULIANDAY(expected_receipt)) DESC) AS risk_tier
    FROM suppliers AS s 
    JOIN purchase_orders AS po ON s.id = po.supplier_id
    GROUP BY s.id
    HAVING COUNT(po.id) >= 3 AND AVG(JULIANDAY(actual_receipt) - JULIANDAY(expected_receipt)) > 0
)

SELECT * FROM cte ORDER BY late_rank, supplier_name ASC
