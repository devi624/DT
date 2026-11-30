SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(name::TEXT)::VARCHAR(100) AS name
FROM {{ source('bronze', 'occupations') }}
