SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(name::TEXT)::VARCHAR(50) AS name
FROM {{ source('bronze', 'age_group') }}
