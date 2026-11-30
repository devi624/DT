SELECT
    shipper_id,
    NULLIF(TRIM(company_name), '') AS company_name,
    NULLIF(TRIM(phone), '') AS phone
FROM {{ source('bronze', 'shippers') }}
