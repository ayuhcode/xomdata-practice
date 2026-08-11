-- Xom Data · Showtime count and average ticket price per film
-- Problem: https://xomdata.com/practice/medium-join-076
-- Solved: 2026-08-11

SELECT
    movie_name,
    genres,
    COUNT(s.id) AS showtime_count,
    ROUND(AVG(ticket_price), 0) AS avg_ticket_price,
    DENSE_RANK() OVER (PARTITION BY genres ORDER BY AVG(ticket_price) DESC) AS rank_in_genre,
    FIRST_VALUE(movie_name) OVER (PARTITION BY genres ORDER BY AVG(ticket_price) DESC) AS top_movie_in_genre 
FROM movies AS m
JOIN showtimes AS s ON m.id = s.movie_id
GROUP BY movie_name, genres
ORDER BY genres, rank_in_genre, movie_name ASC
