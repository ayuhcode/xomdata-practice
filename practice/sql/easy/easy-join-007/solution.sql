-- Xom Data · Deal count per client
-- Problem: https://xomdata.com/practice/easy-join-007
-- Solved: 2026-12-20

-- Write your SQL here
SELECT client_name, COUNT(d.id) AS num_deals FROM clients c
JOIN deals d ON c.id = d.client_id
GROUP BY client_name
ORDER BY COUNT(d.id) DESC, client_name ASC
