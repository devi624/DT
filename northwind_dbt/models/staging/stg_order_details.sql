SELECT
    order_id,
    product_id,
    unit_price,
    quantity,
    discount
FROM {{ source('bronze', 'order_details') }}
