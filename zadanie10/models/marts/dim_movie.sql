SELECT
    m.id AS movie_id,
    m.title,
    m.release_year,
    STRING_AGG(g.name, ', ' ORDER BY g.name) AS genres
FROM {{ ref('stg_movies') }} m
LEFT JOIN {{ ref('stg_genres_movies') }} gm ON m.id = gm.movie_id
LEFT JOIN {{ ref('stg_genres') }} g ON gm.genre_id = g.id
GROUP BY m.id, m.title, m.release_year
