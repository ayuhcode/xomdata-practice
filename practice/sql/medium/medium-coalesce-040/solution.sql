-- Xom Data · Book count and average price by genre
-- Problem: https://xomdata.com/practice/medium-coalesce-040
-- Solved: 2026-08-06

SELECT
    genre_name,
    COALESCE(COUNT(b.id), 0) AS book_count,
    COALESCE(ROUND(AVG(price), 0), 0) AS avg_price,
    COALESCE(MIN(price), 0) AS min_price,
    COALESCE(MAX(price), 0) AS max_price,
    COALESCE(MAX(price) - MIN(price), 0) AS price_range,
    RANK() OVER (ORDER BY COUNT(b.id) DESC) AS coverage_rank,
    NTILE(3) OVER (ORDER BY COUNT(b.id) DESC) AS library_focus
FROM genres AS g
LEFT JOIN books AS b ON g.id = b.genre_id
GROUP BY genre_id, genre_name
ORDER BY coverage_rank, genre_name ASC
