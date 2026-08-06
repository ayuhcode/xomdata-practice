-- Xom Data · Top 10 highest-paid employees and their leave days
-- Problem: https://xomdata.com/practice/medium-agg-127
-- Solved: 2026-08-06

WITH cte AS (
    SELECT
        e.full_name,
        e.employee_code,
        d.department_name,
        e.department_id,
        SUM(p.net_salary) AS total_received_salary,
        (
            SELECT COUNT(*) 
            FROM leaves 
            WHERE employee_id = e.id AND status = 'duyet'
        ) AS leave_count
    FROM departments AS d
    JOIN employees AS e ON d.id = e.department_id
    JOIN payroll AS p ON e.id = p.employee_id
    GROUP BY 
        e.id, 
        e.full_name, 
        e.employee_code, 
        d.department_name, 
        e.department_id
),

cte2 AS (
    SELECT
        full_name,
        employee_code,
        department_name,
        total_received_salary,
        leave_count,
        ROUND(
            (total_received_salary - AVG(total_received_salary) OVER (PARTITION BY department_id)) * 100.0 
            / AVG(total_received_salary) OVER (PARTITION BY department_id), 
            2
        ) AS pct_above_dept_avg
    FROM cte
)

SELECT 
    full_name,
    employee_code,
    department_name,
    total_received_salary,
    leave_count,
    pct_above_dept_avg 
FROM cte2
ORDER BY total_received_salary DESC, employee_code ASC
LIMIT 10;
