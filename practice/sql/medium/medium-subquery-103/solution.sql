-- Xom Data · Products more expensive than the category average
-- Problem: https://xomdata.com/practice/medium-subquery-103
-- Solved: 2026-08-06

SELECT
    product_name,
    category,
    price,
    ROUND(price - (SELECT AVG(price) OVER (PARTITION BY category) FROM products AS p2 WHERE p.category = p2.category), 0) AS diff_from_avg,
    ROUND((price - (SELECT AVG(price) OVER (PARTITION BY category) FROM products AS p2 WHERE p.category = p2.category)) * 100.0 / (SELECT AVG(price) OVER (PARTITION BY category) FROM products AS p2 WHERE p.category = p2.category), 2) AS pct_above
FROM products AS p
WHERE price > (SELECT AVG(price) OVER (PARTITION BY category) FROM products AS p2 WHERE p.category = p2.category)
ORDER BY pct_above DESC, product_name ASC;
