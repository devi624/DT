SELECT
    category_id,
    NULLIF(TRIM(category_name), '') AS category_name,
    NULLIF(TRIM(description), '') AS description
FROM {{ source('bronze', 'categories') }}
