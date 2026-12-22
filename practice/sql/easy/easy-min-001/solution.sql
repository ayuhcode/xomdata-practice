-- Xom Data · Cheapest domestic fare
-- Problem: https://xomdata.com/practice/easy-min-001
-- Solved: 2026-12-22

-- Write your SQL here
SELECT MIN(price) AS lowest_price FROM flights
WHERE route_type LIKE ('Domestic')
