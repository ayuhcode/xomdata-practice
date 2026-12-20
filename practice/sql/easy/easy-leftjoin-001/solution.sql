-- Xom Data · Users who never took a ride
-- Problem: https://xomdata.com/practice/easy-leftjoin-001
-- Solved: 2026-12-20

-- Write your SQL here
SELECT user_name, joined_date FROM users u
LEFT JOIN rides r ON u.id = r.user_id
GROUP BY user_name, joined_date
HAVING COUNT(r.id) = 0
