-- Xom Data · Total sales by org branch
-- Problem: https://xomdata.com/practice/hard-hierarchical-001
-- Solved: 2026-08-09

WITH RECURSIVE cte AS (
    SELECT
        id AS root_id,
        id AS descendant_id
    FROM agents
    UNION ALL
    SELECT
        c.root_id,
        a.id AS descendant_id
    FROM cte AS c
    JOIN agents AS a ON a.manager_id = c.descendant_id 
)

SELECT
    c.root_id AS agent_id,
    a.name AS agent_name,
    a.direct_sales AS direct_sales,
    SUM(a.direct_sales) AS team_total
FROM cte AS c
JOIN agents AS a ON c.descendant_id = a.id
GROUP BY c.root_id
ORDER BY team_total DESC, agent_id ASC
