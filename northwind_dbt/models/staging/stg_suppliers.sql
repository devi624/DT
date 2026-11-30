SELECT
    supplier_id,
    NULLIF(TRIM(company_name), '') AS company_name,
    NULLIF(TRIM(contact_name), '') AS contact_name,
    NULLIF(TRIM(contact_title), '') AS contact_title,
    NULLIF(TRIM(address), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(NULLIF(TRIM(region), ''), 'NULL') AS region,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country,
    NULLIF(TRIM(phone), '') AS phone,
    NULLIF(NULLIF(TRIM(fax), ''), 'NULL') AS fax,
    NULLIF(NULLIF(TRIM(home_page), ''), 'NULL') AS home_page
FROM {{ source('bronze', 'suppliers') }}
