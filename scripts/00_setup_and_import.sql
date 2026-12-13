-- 00_setup_and_import.sql
-- Creates the database, table, and imports imdb_movies.csv cleanly.

CREATE DATABASE IF NOT EXISTS mariadb_sql;
USE mariadb_sql;

DROP TABLE IF EXISTS movies;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    names VARCHAR(255),
    release_date DATE,
    score DECIMAL(4,1),
    genre VARCHAR(255),
    overview TEXT,
    crew TEXT,
    orig_title VARCHAR(255),
    status VARCHAR(50),
    orig_lang VARCHAR(50),
    budget DECIMAL(15,2),
    revenue DECIMAL(15,2),
    country VARCHAR(10)
);

LOAD DATA LOCAL INFILE 'data/imdb_movies.csv'
INTO TABLE movies
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(names, @date_x, score, genre, overview, crew, orig_title, @status, @orig_lang, budget, revenue, @country)
SET
    release_date = STR_TO_DATE(TRIM(@date_x), '%m/%d/%Y'),
    status       = TRIM(@status),
    orig_lang    = TRIM(@orig_lang),
    country      = TRIM(REPLACE(@country, '\r', ''));

-- Verify the import
SELECT COUNT(*) AS total_movies FROM movies;
SELECT id, names, release_date, score, orig_lang, budget, revenue FROM movies LIMIT 5;