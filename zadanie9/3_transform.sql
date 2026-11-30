
CREATE SCHEMA IF NOT EXISTS gold;


CREATE TABLE IF NOT EXISTS gold.dim_time (
    time_id INT PRIMARY KEY,
    full_time TIME NOT NULL,
    hour INT NOT NULL,
    minute INT NOT NULL,
    second INT NOT NULL,
    time_of_day VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    day INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    quarter INT NOT NULL,
    year INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(20) NOT NULL,
    is_weekend BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS gold.dim_user (
    user_id INT PRIMARY KEY,
    gender CHAR(1),
    age_group VARCHAR(50),
    occupation VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS gold.dim_movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INT,
    genres TEXT
);

CREATE TABLE IF NOT EXISTS gold.fact_rating (
    rating_id INT PRIMARY KEY,
    user_id INT NOT NULL REFERENCES gold.dim_user(user_id),
    movie_id INT NOT NULL REFERENCES gold.dim_movies(movie_id),
    date_id INT NOT NULL REFERENCES gold.dim_date(date_id),
    time_id INT NOT NULL REFERENCES gold.dim_time(time_id),
    rating NUMERIC(2, 1) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_fact_rating_user_id ON gold.fact_rating(user_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_movie_id ON gold.fact_rating(movie_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_date_id ON gold.fact_rating(date_id);
CREATE INDEX IF NOT EXISTS idx_fact_rating_time_id ON gold.fact_rating(time_id);

TRUNCATE TABLE gold.fact_rating, gold.dim_user, gold.dim_movies, gold.dim_date, gold.dim_time;


BEGIN;

INSERT INTO gold.dim_time (time_id, full_time, hour, minute, second, time_of_day)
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
    FROM silver.ratings
    WHERE rated_at IS NOT NULL
) sub;

INSERT INTO gold.dim_date (date_id, full_date, day, month, month_name, quarter, year, day_of_week, day_name, is_weekend)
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
    SELECT DISTINCT rated_at::DATE AS d
    FROM silver.ratings
    WHERE rated_at IS NOT NULL
) sub;

INSERT INTO gold.dim_user (user_id, gender, age_group, occupation, zip_code)
SELECT
    u.id AS user_id,
    u.gender,
    ag.name AS age_group,
    o.name AS occupation,
    u.zip_code
FROM silver.users u
LEFT JOIN silver.age_group ag ON u.age_group_id = ag.id
LEFT JOIN silver.occupations o ON u.occupation_id = o.id;

INSERT INTO gold.dim_movies (movie_id, title, release_year, genres)
SELECT
    m.id AS movie_id,
    m.title,
    m.release_year,
    STRING_AGG(g.name, ', ' ORDER BY g.name) AS genres
FROM silver.movies m
LEFT JOIN silver.genres_movies gm ON m.id = gm.movie_id
LEFT JOIN silver.genres g ON gm.genre_id = g.id
GROUP BY m.id, m.title, m.release_year;

INSERT INTO gold.fact_rating (rating_id, user_id, movie_id, date_id, time_id, rating)
SELECT
    r.id AS rating_id,
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT AS date_id,
    TO_CHAR(DATE_TRUNC('second', r.rated_at), 'HH24MISS')::INT AS time_id,
    r.rating
FROM silver.ratings r
WHERE r.rated_at IS NOT NULL;

COMMIT;