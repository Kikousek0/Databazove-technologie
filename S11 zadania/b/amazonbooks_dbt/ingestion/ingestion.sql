CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.books;
CREATE TABLE bronze.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    year TEXT,
    publisher TEXT
);

DROP TABLE IF EXISTS bronze.users;
CREATE TABLE bronze.users (
    user_id TEXT,
    fname TEXT,
    lname TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    education_id TEXT
);

DROP TABLE IF EXISTS bronze.occupations;
CREATE TABLE bronze.occupations (
    occupation_id TEXT,
    name TEXT
);

DROP TABLE IF EXISTS bronze.education_levels;
CREATE TABLE bronze.education_levels (
    education_id TEXT,
    name TEXT
);

DROP TABLE IF EXISTS bronze.ratings;
CREATE TABLE bronze.ratings (
    isbn TEXT,
    user_id TEXT,
    rating TEXT,
    datetime TEXT
);

-- Všetky COPY na konci
COPY bronze.books (isbn, title, author, year, publisher)
FROM 'C:/amazonbooks/books.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

COPY bronze.users (user_id, fname, lname, age, gender, occupation_id, education_id)
FROM 'C:/amazonbooks/users.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

COPY bronze.occupations (occupation_id, name)
FROM 'C:/amazonbooks/occupations.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

COPY bronze.education_levels (education_id, name)
FROM 'C:/amazonbooks/education_levels.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

COPY bronze.ratings (isbn, user_id, rating, datetime)
FROM 'C:/amazonbooks/ratings.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');