-- Xom Data · Accounts that must be renamed
-- Problem: https://xomdata.com/practice/easy-length-001
-- Solved: 2026-12-20

-- Write your SQL here
SELECT 
    username,
    level
FROM players
WHERE length(username) < 6
