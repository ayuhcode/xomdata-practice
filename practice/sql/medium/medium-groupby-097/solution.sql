-- Xom Data · Top 10 most-engaged posts
-- Problem: https://xomdata.com/practice/medium-groupby-097
-- Solved: 2026-08-08

SELECT 
    full_name,
    post_type,
    post_date,
    (like_count + comment_count + share_count) AS total_interactions,
    RANK() OVER (ORDER BY (like_count + comment_count + share_count) DESC) AS overall_rank,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY (like_count + comment_count + share_count) DESC, post_date ASC) AS rank_in_author,
    ROUND((like_count + comment_count + share_count) * 100.0 / (SELECT MAX(like_count + comment_count + share_count) FROM posts), 2) AS pct_of_top
FROM users AS u 
JOIN posts AS p ON u.id = p.user_id
ORDER BY overall_rank ASC, full_name ASC, rank_in_author ASC
