SELECT DISTINCT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    d AS full_date,
    EXTRACT(DAY FROM d)::INT AS day,
    EXTRACT(MONTH FROM d)::INT AS month,
    TRIM(TO_CHAR(d, 'Month')) AS month_name,
    EXTRACT(QUARTER FROM d)::INT AS quarter,
    EXTRACT(YEAR FROM d)::INT AS year,
    EXTRACT(ISODOW FROM d)::INT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day')) AS day_name,
    EXTRACT(ISODOW FROM d) IN (6, 7) AS is_weekend
FROM (
    SELECT order_date::DATE AS d FROM {{ ref('stg_orders') }} WHERE order_date IS NOT NULL
    UNION
    SELECT required_date::DATE AS d FROM {{ ref('stg_orders') }} WHERE required_date IS NOT NULL
    UNION
    SELECT shipped_date::DATE AS d FROM {{ ref('stg_orders') }} WHERE shipped_date IS NOT NULL
) dates
