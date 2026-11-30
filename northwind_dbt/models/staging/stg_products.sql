SELECT
    product_id,
    NULLIF(TRIM(product_name), '') AS product_name,
    supplier_id,
    category_id,
    NULLIF(TRIM(quantity_per_unit), '') AS quantity_per_unit,
    unit_price,
    units_in_stock,
    units_on_order,
    reorder_level,
    (discontinued = 1) AS discontinued
FROM {{ source('bronze', 'products') }}
