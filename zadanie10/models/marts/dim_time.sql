SELECT DISTINCT
    TO_CHAR(t, 'HH24MISS')::INT AS time_id,
    t::TIME AS full_time,
    EXTRACT(HOUR FROM t)::INT AS hour,
    EXTRACT(MINUTE FROM t)::INT AS minute,
    EXTRACT(SECOND FROM t)::INT AS second,
    CASE
        WHEN EXTRACT(HOUR FROM t) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM t) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN EXTRACT(HOUR FROM t) BETWEEN 18 AND 21 THEN 'Evening'
        ELSE 'Night'
    END AS time_of_day
FROM (
    SELECT DISTINCT DATE_TRUNC('second', rated_at) AS t
    FROM {{ ref('stg_ratings') }}
    WHERE rated_at IS NOT NULL
) sub
