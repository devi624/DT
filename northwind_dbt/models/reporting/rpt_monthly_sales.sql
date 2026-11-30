SELECT
    CONCAT(d.year, '-', LPAD(d.month::TEXT, 2, '0')) AS year_month,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_date') }} d ON f.order_date_id = d.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month
