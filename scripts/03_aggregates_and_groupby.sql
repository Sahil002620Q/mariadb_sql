-- Easy --

-- Task 1 : Find the total number of movies in the table. --
SELECT COUNT(*) AS total_movies FROM movies;

-- Task 2 : Find the average movie score rounded to 2 decimal places, plus the lowest and highest score in the same query. --
select ROUND(AVG(score),2) AS avg_score, 
MIN(score) AS min_score, 
MAX(score) AS max_score                             
FROM movies;

-- Task 3 : Find the total combined revenue of all movies in the table. --
SELECT SUM(revenue) AS total_imdb_revenue FROM movies;

-- Task 4 : Count how many unique original languages exist in the table. --
SELECT COUNT(DISTINCT orig_lang) AS unique_original_languages FROM movies;

-- Medium --

-- Task 5 : Count how many movies exist for each movie status. --
SELECT status, COUNT(*) as total FROM movies
group by status;

-- Task 6 : Find the number of movies and the average score (rounded to 2 decimals) for each original language. Sort by the number of movies from highest to lowest, showing only the top 10 languages. --
SELECT orig_lang,COUNT(*) AS total_movies, ROUND(AVG(score),2) AS average FROM movies
GROUP BY orig_lang
ORDER BY orig_lang DESC 
LIMIT 10;

-- Task 7 : Find the total budget, total revenue, and average score of movies for each original language, considering only movies released from 2015-01-01 onward. --
SELECT orig_lang, SUM(budget) AS total_lang_budget , SUM(revenue) AS total_lang_revenue, AVG(score) AS avg_lang_score FROM movies
where release_date >= '2015-01-01'
group by orig_lang;

-- Hard --

-- Task 8 : Find all original languages that have at least 50 movies, displaying the language, movie count, and rounded average score. Sort by average score from highest to lowest. --
SELECT orig_lang, COUNT(names) AS movie_count, ROUND(AVG(score),2) AS avg_lang_score 
FROM movies 
GROUP BY orig_lang
HAVING COUNT(names) >= 50
ORDER BY avg_lang_score DESC;

-- Task 9 : Find the top 5 release years with the highest total revenue (extract the year using YEAR(release_date)). Exclude any rows where release_date is NULL. --
SELECT YEAR(release_date) AS release_year, SUM(revenue) AS yearly_revenue 
FROM movies 
GROUP BY YEAR(release_date) 
-- HAVING release_date IS NOT NULL --
ORDER BY yearly_revenue 
DESC LIMIT 5;

-- Task 10 : Among movies that contain 'Action' in their genre and have a score of at least 70, find the countries (country) that have more than 20 such movies, sorted by average revenue from highest to lowest. --
SELECT countries, 
FROM movies
where genre in ('Action') AND score >= 70
GROUP BY 
