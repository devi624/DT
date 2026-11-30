SELECT
    r.id AS rating_id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(DATE_TRUNC('second', r.rated_at), 'HH24MISS')::INT AS time_id,
    r.rating
FROM {{ ref('stg_ratings') }} r
WHERE r.rated_at IS NOT NULL
