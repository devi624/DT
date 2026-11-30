SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(gender::TEXT)::CHAR(1) AS gender,
    NULLIF(TRIM(age_group_id::TEXT), '')::INT AS age_group_id,
    NULLIF(TRIM(occupation_id::TEXT), '')::INT AS occupation_id,
    TRIM(zip_code::TEXT)::VARCHAR(20) AS zip_code
FROM {{ source('bronze', 'users') }}
