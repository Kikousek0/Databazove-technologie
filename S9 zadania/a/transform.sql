CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE gold.dim_user (
    user_id INT NOT NULL UNIQUE,
    gender CHAR(1) NOT NULL CHECK(gender IN('M','F')),
    zip_code VARCHAR(10),
    age_group VARCHAR(20) NOT NULL,
    OCCUPATION VARCHAR(50) NOT NULL
);
CREATE TABLE gold.dim_movie (
    movie_id INT NOT NULL UNIQUE,
    title VARCHAR(200) NOT NULL,
    release_year INT
);
CREATE TABLE gold.fact_rating(
    rating_id INT PRIMARY KEY,
    user_id INT NOT NULL REFERENCES gold_dim_user(user_id),
    movie_id INT NOT NULL REFERENCES gold_dim_movie(movie_id),
    date_id INT NOT NULL REFERENCES gold_dim_date(date_id),
    time_id INT NOT NULL REFERENCES gold_dim_time(time_id),
    rating NUMERIC(2,1) NOT NULL CHECK (rating BETWEEN 1 AND 5),
    rating_count INT NOT NULL,
    rating_percentage INT NOT NULL
);
