SELECT
    ROW_NUMBER() OVER (ORDER BY o.order_id, od.product_id) AS sales_id,
    o.order_id,
    od.product_id,
    o.customer_id,
    o.employee_id,
    o.shipper_id,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS order_date_id,
    CASE WHEN o.required_date IS NOT NULL THEN TO_CHAR(o.required_date, 'YYYYMMDD')::INT END AS required_date_id,
    CASE WHEN o.shipped_date IS NOT NULL THEN TO_CHAR(o.shipped_date, 'YYYYMMDD')::INT END AS shipped_date_id,
    od.unit_price,
    od.quantity,
    od.discount,
    o.freight,
    ROUND((od.unit_price * od.quantity * (1 - od.discount))::NUMERIC, 2) AS total_amount
FROM {{ ref('stg_order_details') }} od
JOIN {{ ref('stg_orders') }} o ON od.order_id = o.order_id
WHERE o.order_date IS NOT NULL
