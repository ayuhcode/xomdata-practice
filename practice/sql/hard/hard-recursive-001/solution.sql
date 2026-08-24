-- Xom Data · Total payroll by org branch
-- Problem: https://xomdata.com/practice/hard-recursive-001
-- Solved: 2026-08-24

WITH RECURSIVE cte AS (
    SELECT manager_id, name, id AS sub_id, 1 AS lvl
    FROM employees
    WHERE manager_id IS NOT NULL

    UNION ALL

    SELECT c.manager_id, e.name, e.id AS sub_id, lvl + 1 AS lvl
    FROM employees AS e
    JOIN cte AS c ON e.manager_id = c.sub_id
),

cte2 AS (
    SELECT
        c.manager_id AS manager_id, 
        e.name AS manager_name,
        c.sub_id AS sub_id,
        COUNT(CASE WHEN lvl = 1 THEN c.sub_id END) OVER (PARTITION BY c.manager_id) AS direct_reports,
        COUNT(c.manager_id) OVER (PARTITION BY c.manager_id) + 1 AS subtree_size,
        (SELECT salary FROM employees WHERE id = c.sub_id) AS sub_salary,
        salary
    FROM cte AS c
    JOIN employees AS e ON c.manager_id = e.id
)

SELECT
    manager_id,
    manager_name,
    direct_reports,
    subtree_size,
    SUM(sub_salary) + salary AS subtree_salary
FROM cte2
GROUP BY manager_id
ORDER BY subtree_salary DESC, manager_id ASC
