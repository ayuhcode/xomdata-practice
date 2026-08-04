-- Xom Data · Portfolio profit/loss
-- Problem: https://xomdata.com/practice/medium-casewhen-047
-- Solved: 2026-08-04

SELECT
    stock_code,
    stock_quantity,
    avg_cost_price,
    current_price,
    (current_price - avg_cost_price) * stock_quantity AS profit_loss,
    ROUND((current_price - avg_cost_price) * 100.0/ avg_cost_price, 2) AS profit_pct,
    CASE
        WHEN (current_price - avg_cost_price) * 100.0/ avg_cost_price > 10 THEN 'Strong Gain'
        WHEN (current_price - avg_cost_price) * 100.0/ avg_cost_price > 0 THEN 'Mild Gain'
        WHEN (current_price - avg_cost_price) * 100.0/ avg_cost_price = 0 THEN 'Break Even'
        WHEN (current_price - avg_cost_price) * 100.0/ avg_cost_price > -10 THEN 'Mild Loss'
        ELSE 'Strong Loss'
    END AS status,
    RANK() OVER (ORDER BY (current_price - avg_cost_price) * 100.0/ avg_cost_price DESC) AS rank_by_pct,
    SUM(avg_cost_price * stock_quantity) OVER (ORDER BY (current_price - avg_cost_price) * 100.0/ avg_cost_price DESC, stock_code ASC) AS cumulative_invested
FROM stocks AS s
JOIN categories AS c ON s.id = c.stock_id
ORDER BY RANK() OVER (ORDER BY (current_price - avg_cost_price) * 100.0/ avg_cost_price DESC) ASC, stock_code ASC
