CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE IF NOT EXISTS gold.dim_user (
    iddim_user INT PRIMARY KEY,
    gender CHAR(1),
    zip_code VARCHAR(255),
    age_group VARCHAR(45),
    occupation VARCHAR(255),
    dim_usercol VARCHAR(45)
);

CREATE TABLE IF NOT EXISTS gold.dim_films (
    iddim_films INT PRIMARY KEY,
    film_title VARCHAR(80),
    release_year VARCHAR(4),
    genre TEXT,
    dim_filmscol VARCHAR(45)
);

CREATE TABLE IF NOT EXISTS gold.dim_date (
    iddim_date SERIAL PRIMARY KEY,
    rated_at DATE UNIQUE,
    day INT,
    month INT,
    year INT,
    week_day INT,
    day_name VARCHAR(15),
    month_name VARCHAR(15),
    quarter INT
);

CREATE TABLE IF NOT EXISTS gold.dim_time (
    iddim_time SERIAL PRIMARY KEY,
    rated_at TIME UNIQUE,
    second INT,
    minute INT,
    hour INT,
    time_of_day VARCHAR(10),
    dim_timecol VARCHAR(45)
);

CREATE TABLE IF NOT EXISTS gold.fact_rating (
    idfact_rating INT PRIMARY KEY,
    rating DOUBLE PRECISION,
    ratings_count INT,
    ratings_percentage INT,
    dim_user_iddim_user INT REFERENCES gold.dim_user(iddim_user),
    dim_films_iddim_films INT REFERENCES gold.dim_films(iddim_films),
    dim_date_iddim_date INT REFERENCES gold.dim_date(iddim_date),
    dim_time_iddim_time INT REFERENCES gold.dim_time(iddim_time)
);
INSERT INTO gold.dim_user (iddim_user, gender, zip_code, age_group, occupation, dim_usercol)
SELECT DISTINCT
    u.user_id,
    LEFT(u.gender, 1),
    u.zip_code,
    COALESCE(ag.name, u.age::TEXT, 'Unknown'),
    COALESCE(o.occupation_name, 'Unknown'),
    NULL
FROM silver.stg_users u
LEFT JOIN silver.stg_age_group ag ON u.age = ag.age_group_id
LEFT JOIN silver.stg_occupations o ON u.occupation_id = o.occupation_id
WHERE u.user_id IS NOT NULL;
INSERT INTO gold.dim_films (iddim_films, film_title, release_year, genre, dim_filmscol)
SELECT
    m.movie_id,
    LEFT(m.movie_title, 80),
    LEFT(m.release_year::TEXT, 4),
    COALESCE(STRING_AGG(DISTINCT g.genre_name, ', ' ORDER BY g.genre_name), ''),
    NULL
FROM silver.stg_movies m
LEFT JOIN silver.stg_genres_movies gm ON m.movie_id = gm.movie_id
LEFT JOIN silver.stg_genres g ON gm.genre_id = g.genre_id
WHERE m.movie_id IS NOT NULL
GROUP BY m.movie_id, m.movie_title, m.release_year;
INSERT INTO gold.dim_date (rated_at, day, month, year, week_day, day_name, month_name, quarter)
SELECT DISTINCT
    r.rated_at::DATE AS rated_at,
    EXTRACT(DAY FROM r.rated_at)::INT AS day,
    EXTRACT(MONTH FROM r.rated_at)::INT AS month,
    EXTRACT(YEAR FROM r.rated_at)::INT AS year,
    EXTRACT(ISODOW FROM r.rated_at)::INT AS week_day,
    LEFT(TO_CHAR(r.rated_at, 'FMDay'), 15) AS day_name,
    LEFT(TO_CHAR(r.rated_at, 'FMMonth'), 15) AS month_name,
    EXTRACT(QUARTER FROM r.rated_at)::INT AS quarter
FROM silver.stg_ratings r
WHERE r.rated_at IS NOT NULL;
INSERT INTO gold.dim_time (rated_at, second, minute, hour, time_of_day, dim_timecol)
SELECT DISTINCT
    r.rated_at::TIME AS rated_at,
    EXTRACT(SECOND FROM r.rated_at)::INT AS second,
    EXTRACT(MINUTE FROM r.rated_at)::INT AS minute,
    EXTRACT(HOUR FROM r.rated_at)::INT AS hour,
    CASE
        WHEN EXTRACT(HOUR FROM r.rated_at) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM r.rated_at) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN EXTRACT(HOUR FROM r.rated_at) BETWEEN 18 AND 22 THEN 'Evening'
        ELSE 'Night'
    END AS time_of_day,
    NULL
FROM silver.stg_ratings r
WHERE r.rated_at IS NOT NULL;
INSERT INTO gold.fact_rating (
    idfact_rating,
    rating,
    ratings_count,
    ratings_percentage,
    dim_user_iddim_user,
    dim_films_iddim_films,
    dim_date_iddim_date,
    dim_time_iddim_time
)
SELECT
    r.ratings_id,
    r.rating::DOUBLE PRECISION,
    COUNT(*) OVER (PARTITION BY r.ratings_movie_id) AS ratings_count,
    ROUND(
        (COUNT(*) FILTER (WHERE r.rating = r.rating) OVER (PARTITION BY r.ratings_movie_id, r.rating)::NUMERIC
        / NULLIF(COUNT(*) OVER (PARTITION BY r.ratings_movie_id), 0)) * 100
    )::INT AS ratings_percentage,
    r.ratings_user_id,
    r.ratings_movie_id,
    d.iddim_date,
    t.iddim_time
FROM silver.stg_ratings r
JOIN gold.dim_date d ON r.rated_at::DATE = d.rated_at
JOIN gold.dim_time t ON r.rated_at::TIME = t.rated_at
WHERE r.ratings_id IS NOT NULL;