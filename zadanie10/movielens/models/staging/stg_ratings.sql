SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    NULLIF(TRIM(user_id::TEXT), '')::INT AS user_id,
    NULLIF(TRIM(movie_id::TEXT), '')::INT AS movie_id,
    NULLIF(TRIM(rating::TEXT), '')::NUMERIC(2, 1) AS rating,
    NULLIF(TRIM(rated_at::TEXT), '')::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}
