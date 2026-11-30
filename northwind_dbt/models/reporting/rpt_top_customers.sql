SELECT
    cu.company_name,
    cu.country,
    COUNT(DISTINCT f.order_id) AS order_count,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_customer') }} cu ON f.customer_id = cu.customer_id
GROUP BY cu.customer_id, cu.company_name, cu.country
ORDER BY total_revenue DESC
LIMIT 10
