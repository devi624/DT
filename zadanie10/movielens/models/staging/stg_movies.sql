SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(title::TEXT)::VARCHAR(255) AS title,
    NULLIF(TRIM(release_year::TEXT), '')::INT AS release_year
FROM {{ source('bronze', 'movies') }}
