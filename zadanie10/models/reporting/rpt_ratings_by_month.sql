SELECT
    CONCAT(d.year, '-', LPAD(d.month::TEXT, 2, '0')) AS year_month,
    COUNT(f.rating_id) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }} d ON f.date_id = d.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month
