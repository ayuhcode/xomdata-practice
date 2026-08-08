-- Xom Data · Players with 3 or more goals
-- Problem: https://xomdata.com/practice/medium-having-187
-- Solved: 2026-08-08

WITH cte AS (
    SELECT
        full_name,
        positions,
        team_name,
        COUNT(g.id) AS goal_count,
        COUNT(DISTINCT match_id) AS scoring_matches,
        COUNT(DISTINCT pen.id) AS cards_received
    FROM teams AS t
    LEFT JOIN players AS p ON t.id = p.team_id
    LEFT JOIN goals AS g ON p.id = g.player_id
    LEFT JOIN penalties AS pen ON p.id = pen.player_id
    GROUP BY p.id
    HAVING goal_count >= 3 AND cards_received < 5
)

SELECT
    full_name,
    positions,
    team_name,
    goal_count,
    scoring_matches,
    cards_received,
    ROUND(goal_count * 1.0 / scoring_matches, 2) AS goals_per_match,
    DENSE_RANK() OVER (ORDER BY goal_count / scoring_matches DESC) AS efficiency_rank,
    RANK() OVER (ORDER BY goal_count DESC) AS volume_rank
FROM cte
ORDER BY efficiency_rank, full_name ASC
