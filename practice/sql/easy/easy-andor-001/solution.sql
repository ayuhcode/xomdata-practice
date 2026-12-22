-- Xom Data · Apartments matching the client's criteria
-- Problem: https://xomdata.com/practice/easy-andor-001
-- Solved: 2026-12-22

-- Write your SQL here
SELECT
    listing_code, district, monthly_rent
FROM apartments
WHERE district IN ('Brookline', 'District 3') AND monthly_rent <= 9000000
