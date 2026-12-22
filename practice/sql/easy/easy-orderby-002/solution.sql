-- Xom Data · Room price list by tier
-- Problem: https://xomdata.com/practice/easy-orderby-002
-- Solved: 2026-12-22

-- Write your SQL here
SELECT
    room_no,
    room_type,
    price
FROM rooms
GROUP BY room_type, room_no, price ORDER BY room_type ASC, price ASC, room_no ASC
