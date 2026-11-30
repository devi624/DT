
CREATE SCHEMA IF NOT EXISTS silver;


CREATE OR REPLACE VIEW silver.occupations AS
SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(name::TEXT)::VARCHAR(100) AS name
FROM bronze.occupations;


CREATE OR REPLACE VIEW silver.age_group AS
SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(name::TEXT)::VARCHAR(50) AS name
FROM bronze.age_group;


CREATE OR REPLACE VIEW silver.movies AS
SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(title::TEXT)::VARCHAR(255) AS title,
    NULLIF(TRIM(release_year::TEXT), '')::INT AS release_year
FROM bronze.movies;


CREATE OR REPLACE VIEW silver.genres AS
SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(name::TEXT)::VARCHAR(50) AS name
FROM bronze.genres;


CREATE OR REPLACE VIEW silver.users AS
SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    TRIM(gender::TEXT)::CHAR(1) AS gender,
    NULLIF(TRIM(age_group_id::TEXT), '')::INT AS age_group_id,
    NULLIF(TRIM(occupation_id::TEXT), '')::INT AS occupation_id,
    TRIM(zip_code::TEXT)::VARCHAR(20) AS zip_code
FROM bronze.users;


CREATE OR REPLACE VIEW silver.genres_movies AS
SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    NULLIF(TRIM(movie_id::TEXT), '')::INT AS movie_id,
    NULLIF(TRIM(genre_id::TEXT), '')::INT AS genre_id
FROM bronze.genres_movies;
CREATE OR REPLACE VIEW silver.ratings AS
SELECT
    NULLIF(TRIM(id::TEXT), '')::INT AS id,
    NULLIF(TRIM(user_id::TEXT), '')::INT AS user_id,
    NULLIF(TRIM(movie_id::TEXT), '')::INT AS movie_id,
    NULLIF(TRIM(rating::TEXT), '')::NUMERIC(2, 1) AS rating,
    NULLIF(TRIM(rated_at::TEXT), '')::TIMESTAMP AS rated_at
FROM bronze.ratings;
