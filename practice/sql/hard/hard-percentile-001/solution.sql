-- Xom Data · Median and percentile salary by department
-- Problem: https://xomdata.com/practice/hard-percentile-001
-- Solved: 2026-08-10

WITH RankedSalaries AS (
    SELECT 
        department,
        salary,
        -- Step 1: Assign percentile ranks from 0 to 1
        PERCENT_RANK() OVER (
            PARTITION BY department 
            ORDER BY salary ASC
        ) AS pr
    FROM employees
)
SELECT DISTINCT
    department,
    -- Step 2 & 3: Find closest salary for p25
    FIRST_VALUE(salary) OVER (
        PARTITION BY department 
        ORDER BY ABS(pr - 0.25) ASC, salary ASC
    ) AS p25,
    
    -- Find closest salary for p50
    FIRST_VALUE(salary) OVER (
        PARTITION BY department 
        ORDER BY ABS(pr - 0.50) ASC, salary ASC
    ) AS p50,
    
    -- Find closest salary for p75
    FIRST_VALUE(salary) OVER (
        PARTITION BY department 
        ORDER BY ABS(pr - 0.75) ASC, salary ASC
    ) AS p75
FROM RankedSalaries
ORDER BY department ASC;
