SELECT
    m.title AS movie_title,
    COUNT(f.rating_id) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_movie') }} m ON f.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(f.rating_id) >= 50
ORDER BY avg_rating DESC, rating_count DESC
LIMIT 15
