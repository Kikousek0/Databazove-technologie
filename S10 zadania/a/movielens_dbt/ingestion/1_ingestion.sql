-- Active: 1790415831302@@localhost@5432@movielens_elt
CREATE DATABASE movielens_elt;
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE TABLE IF NOT EXISTS bronze.age_group (
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'age_group.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.genres (
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'genre.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.genres_movies (
    id TEXT,
    movie_id TEXT,
    genre_id TEXT,
    _source_file TEXT DEFAULT 'genres_movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.movies (
    id TEXT,
    title TEXT,
    release_year TEXT,
    _source_file TEXT DEFAULT 'movies.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.occupations (
    id TEXT,
    name TEXT,
    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.ratings (
    id TEXT,
    user_id TEXT,
    movie_id TEXT,
    rating TEXT,
    rated_at TEXT,
    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.users (
    id TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    zip_code TEXT,
    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

copy bronze.age_group (id, name) FROM 'C:/Movielens/age_group.csv' DELIMITER ',' CSV HEADER;
copy bronze.genres (id, name) FROM 'C:/Movielens/genres.csv' DELIMITER ',' CSV HEADER;
copy bronze.genres_movies (id, movie_id, genre_id) FROM 'C:/Movielens/genres_movies.csv' DELIMITER ',' CSV HEADER;
copy bronze.movies (id, title, release_year) FROM 'C:/Movielens/movies.csv' DELIMITER ',' CSV HEADER;
copy bronze.occupations (id, name) FROM 'C:/Movielens/occupations.csv' DELIMITER ',' CSV HEADER;
copy bronze.ratings (id, user_id, movie_id, rating, rated_at) FROM 'C:/Movielens/ratings.csv' DELIMITER ',' CSV HEADER;
copy bronze.users (id, age, gender, occupation_id, zip_code) FROM 'C:/Movielens/users.csv' DELIMITER ',' CSV HEADER;