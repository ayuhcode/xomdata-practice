-- Xom Data · Basic-plan subscribers
-- Problem: https://xomdata.com/practice/easy-like-001
-- Solved: 2026-08-01

select
phone_number,
full_name,
plans
from subscribers
where plans like '%basic%' or plans like '%BASIC' or plans like '%Basic'
order by full_name asc
