
CREATE SCHEMA IF NOT EXISTS bronze;


CREATE TABLE IF NOT EXISTS bronze.occupations (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS bronze.age_group (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS bronze.movies (
    id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INT
);

CREATE TABLE IF NOT EXISTS bronze.genres (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS bronze.users (
    id INT PRIMARY KEY,
    gender CHAR(1),
    age_group_id INT REFERENCES bronze.age_group(id),
    occupation_id INT REFERENCES bronze.occupations(id),
    zip_code VARCHAR(20)
);
CREATE TABLE IF NOT EXISTS bronze.genres_movies (
    id INT PRIMARY KEY,
    movie_id INT REFERENCES bronze.movies(id),
    genre_id INT REFERENCES bronze.genres(id)
);

CREATE TABLE IF NOT EXISTS bronze.ratings (
    id INT PRIMARY KEY,
    user_id INT REFERENCES bronze.users(id),
    movie_id INT REFERENCES bronze.movies(id),
    rating NUMERIC(2, 1),
    rated_at TIMESTAMP
);
BEGIN;

\COPY bronze.occupations FROM 'data/occupations.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.age_group FROM 'data/age_group.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.movies FROM 'data/movies.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.genres FROM 'data/genres.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.users FROM 'data/users.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.genres_movies FROM 'data/genres_movies.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.ratings FROM 'data/ratings.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COMMIT;