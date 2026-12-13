USE mariadb_sql;

-- Easy --

-- Task 1 : Display the first 10 rows from movies. --
SELECT * FROM movies LIMIT 10;

-- Task 2 : Show only names, release_date, score, and genre for the first 15 movies. --
SELECT names,release_date,score,genre from movies LIMIT 15;

-- Task 3 : List all unique languages (orig_lang) using DISTINCT. --
SELECT DISTINCT orig_lang FROM movies;

-- Task 4 : List all unique movie statuses (status) using DISTINCT. --
SELECT DISTINCT status FROM movies; 

-- Medium --

-- Task 5 : Find all movies with a score greater than or equal to 85. --
SELECT names,score FROM movies WHERE score >= 85;

-- Task 6 : Find all Avengers movies using LIKE '%Avengers%' (show names, release_date, score, budget, and revenue). --
SELECT names, release_date, score, budget,revenue FROM movies WHERE names LIKE '%Avengers%';

-- Task 7 : Find all movies where genre contains 'Action' and score is at least 80. --
SELECT names,genre,score FROM movies WHERE genre LIKE '%Action%' and score >= 80;

-- Task 8 : Show the top 10 highest-revenue movies (ORDER BY revenue DESC LIMIT 10). --
SELECT names,revenue, FROM movies ORDER BY revenue DESC LIMIT 10;

-- Hard --

-- Task 9 : Find all movies with a score BETWEEN 75 AND 85 and orig_lang IN ('English', 'Japanese', 'Hindi'). --
SELECT names,score,orig_lang FROM movies WHERE score BETWEEN 75 AND 85 AND orig_lang IN ('English', 'Japanese', 'Hindi');

-- Task 10 : Sort all movies by score DESC, revenue DESC, skip the first 10 rows, and display the next 10 using LIMIT 10 OFFSET 10. --
SELECT names,score,revenue FROM movies ORDER BY score,revenue LIMIT 10 OFFSET 10;

-- Task 11 : Find movies released from '2018-01-01' onward that have either 'Science Fiction' or 'Fantasy' in genre, and have revenue > 500000000. Group the OR properly with parentheses, sort by revenue DESC, and limit to 10 rows. --
SELECT names,release_date,genre,revenue FROM movies where (genre LIKE '%Science Fiction%' OR genre LIKE '%Fantasy%') AND release_date >= '2018-01-01' and revenue > 500000000 order by revenue desc LIMIT 10;
