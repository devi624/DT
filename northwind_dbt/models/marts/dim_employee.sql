SELECT
    employee_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    first_name,
    last_name,
    title,
    title_of_courtesy,
    birth_date::DATE AS birth_date,
    hire_date::DATE AS hire_date,
    city,
    region,
    country,
    reports_to
FROM {{ ref('stg_employees') }}
