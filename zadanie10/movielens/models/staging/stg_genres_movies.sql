SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    NULLIF(TRIM(movie_id::TEXT), '')::INT AS movie_id,
    NULLIF(TRIM(genre_id::TEXT), '')::INT AS genre_id
FROM {{ source('bronze', 'genres_movies') }}
