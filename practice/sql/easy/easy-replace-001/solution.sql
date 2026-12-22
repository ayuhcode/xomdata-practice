-- Xom Data · Article URLs from headlines
-- Problem: https://xomdata.com/practice/easy-replace-001
-- Solved: 2026-12-22

-- Write your SQL here
SELECT
 title,
 replace(title, ' ','-') AS url_slug
FROM articles
