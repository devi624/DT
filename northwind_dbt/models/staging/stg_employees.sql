SELECT
    employee_id,
    NULLIF(TRIM(last_name), '') AS last_name,
    NULLIF(TRIM(first_name), '') AS first_name,
    NULLIF(TRIM(title), '') AS title,
    NULLIF(TRIM(title_of_courtesy), '') AS title_of_courtesy,
    birth_date,
    hire_date,
    NULLIF(TRIM(address), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(NULLIF(TRIM(region), ''), 'NULL') AS region,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country,
    NULLIF(TRIM(home_phone), '') AS home_phone,
    NULLIF(TRIM(extension), '') AS extension,
    NULLIF(TRIM(notes), '') AS notes,
    reports_to
FROM {{ source('bronze', 'employees') }}
