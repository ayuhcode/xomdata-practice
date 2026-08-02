-- Xom Data · Total balance across the bank
-- Problem: https://xomdata.com/practice/easy-sum-003
-- Solved: 2026-08-02

SELECT
    SUM(balance) AS total_balance
FROM accounts
