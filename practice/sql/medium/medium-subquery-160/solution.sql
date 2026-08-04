-- Xom Data · Low-activity users
-- Problem: https://xomdata.com/practice/medium-subquery-160
-- Solved: 2026-08-04

WITH user_totals AS (
    -- Step 1: Calculate aggregate metrics for EVERY user in the database
    SELECT 
        u.id,
        u.user_name,
        COUNT(o.id) AS order_count,
        SUM(o.value) AS total_value,
        AVG(o.value) AS avg_order_value
    FROM users u
    LEFT JOIN orders o ON u.id = o.user_id
    GROUP BY u.id, u.user_name
),
system_avg AS (
    -- Step 2: Calculate the average TOTAL value across all users in the system
    SELECT AVG(COALESCE(total_value, 0)) AS avg_user_total
    FROM user_totals
),
filtered_users AS (
    -- Step 3: Filter users who have 0 orders OR total_value < overall average
    SELECT 
        ut.user_name,
        ut.order_count,
        ut.total_value,
        ut.avg_order_value,
        CASE 
            WHEN ut.order_count = 0 THEN 'Inactive'
            WHEN COALESCE(ut.total_value, 0) < sa.avg_user_total THEN 'Low'
            ELSE 'Normal'
        END AS tier
    FROM user_totals ut
    CROSS JOIN system_avg sa
    WHERE ut.order_count = 0 
       OR ut.total_value < sa.avg_user_total
)
-- Step 4: Rank and calculate percentile position among filtered results
SELECT 
    user_name,
    order_count,
    total_value,
    avg_order_value,
    tier,
    RANK() OVER (ORDER BY COALESCE(total_value, 0) ASC) AS activity_rank,
    ROUND(
        IFNULL(PERCENT_RANK() OVER (ORDER BY COALESCE(total_value, 0) ASC) * 100, 0),
        2
    ) AS pct_above_peers
FROM filtered_users
ORDER BY activity_rank ASC, user_name ASC;
