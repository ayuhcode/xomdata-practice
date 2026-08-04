-- Xom Data · Stock-in history by supplier
-- Problem: https://xomdata.com/practice/medium-join-014
-- Solved: 2026-08-04

WITH cte AS (
    SELECT
        warehouse_name,
        COUNT(si.id) AS import_count,
        COUNT(DISTINCT product_id) AS distinct_product_count,
        COUNT(DISTINCT suppliers) AS distinct_supplier_count,
        MAX(import_date) AS last_import_date,
        RANK() OVER (ORDER BY COUNT(*) DESC) AS activity_rank
    FROM stock_imports AS si
    JOIN products AS p ON p.id = si.product_id
    JOIN warehouses AS w ON w.id = si.warehouse_id
    GROUP BY warehouse_id
)

SELECT 
    *,
    LAG(warehouse_name, 1) OVER (ORDER BY activity_rank ASC, warehouse_name ASC) AS prev_warehouse
FROM cte
ORDER BY activity_rank ASC, warehouse_name ASC
