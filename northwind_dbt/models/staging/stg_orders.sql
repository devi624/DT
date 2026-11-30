SELECT
    order_id,
    TRIM(customer_id) AS customer_id,
    employee_id,
    order_date,
    required_date,
    shipped_date,
    ship_via AS shipper_id,
    freight,
    NULLIF(TRIM(ship_name), '') AS ship_name,
    NULLIF(TRIM(ship_address), '') AS ship_address,
    NULLIF(TRIM(ship_city), '') AS ship_city,
    NULLIF(NULLIF(TRIM(ship_region), ''), 'NULL') AS ship_region,
    NULLIF(TRIM(ship_postal_code), '') AS ship_postal_code,
    NULLIF(TRIM(ship_country), '') AS ship_country
FROM {{ source('bronze', 'orders') }}
