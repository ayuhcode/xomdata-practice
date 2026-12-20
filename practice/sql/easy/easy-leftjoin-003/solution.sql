-- Xom Data · Booking count per branch
-- Problem: https://xomdata.com/practice/easy-leftjoin-003
-- Solved: 2026-12-20

-- Write your SQL here
SELECT 
    branch_name, 
    COALESCE(COUNT(bo.id), 0) AS num_bookings
FROM branches b 
LEFT JOIN bookings bo ON b.id = bo.branch_id
GROUP BY branch_name
ORDER BY branch_name ASC
