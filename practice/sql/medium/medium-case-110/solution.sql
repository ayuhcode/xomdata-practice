-- Xom Data · Classify products by sales velocity
-- Problem: https://xomdata.com/practice/medium-case-110
-- Solved: 2026-08-03

SELECT
    name,
    categories,
    total_sold,
    CASE
        WHEN total_sold >= 100 THEN 'Best Seller'
        WHEN total_sold >= 50 THEN 'Average'
        ELSE 'Slow Mover'
    END AS classification,
    DENSE_RANK() OVER (PARTITION BY categories ORDER BY total_sold DESC) AS rank_in_cat,
    ROUND((total_sold * 100.0) / SUM(total_sold) OVER (PARTITION BY categories), 2) AS pct_of_cat_total
FROM (
    SELECT
        name,
        categories,
        IFNULL(SUM(quantity), 0) AS total_sold
    FROM products AS p 
    JOIN transactions AS t ON p.id = t.product_id
    GROUP BY name, categories
) AS s
ORDER BY categories ASC, rank_in_cat ASC, name ASC;
