SELECT
    u.id AS user_id,
    u.gender,
    ag.name AS age_group,
    o.name AS occupation,
    u.zip_code
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_age_group') }} ag ON u.age_group_id = ag.id
LEFT JOIN {{ ref('stg_occupations') }} o ON u.occupation_id = o.id
