-- Xom Data · Normalizing emails before matching
-- Problem: https://xomdata.com/practice/easy-lower-001
-- Solved: 2026-12-22

-- Write your SQL here
SELECT DISTINCT
    email,
    LOWER(email) AS normalized_email
FROM subscribers
