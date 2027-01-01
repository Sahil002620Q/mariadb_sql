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
SELECT COUNT(DISTINCT orig_lang) AS unique_original_languages FROM movies; and prev file USE mariadb_sql;

-- Easy --

-- Task 1 : Drop movies_sandbox if it already exists (DROP TABLE IF EXISTS movies_sandbox;), then create a fresh copy of movies called movies_sandbox. --
DROP TABLE IF EXISTS movies_sandbox;
CREATE TABLE movies_sandbox AS SELECT * FROM movies;

-- Task 2 : Insert one new custom movie into movies_sandbox (pick any title, release date, score, genre, language, and status you like), then SELECT it back to verify. --
INSERT INTO movies_sandbox(names, release_date, score, genre, orig_lang, status)
Values('Avengers: Doomsday','2026-12-17',8.4,'Action, Adventure, Science Fiction, Fantasy, Thriller','English','Unreleased');
SELECT * FROM movies_sandbox 
WHERE names = 'Avengers: Doomsday';

-- Task 3 : Update the score of that movie you just inserted using WHERE names = '...', then SELECT it to confirm the change. --
update movies_sandbox
set score = 8.7
where names = 'Avengers: Doomsday';
SELECT names,score from movies_sandbox;

-- Medium --

-- Task 4 : Insert two more custom movies in a single INSERT INTO ... VALUES (...), (...); statement. --
INSERT INTO movies_sandbox(names, release_date, score, genre, orig_lang, status)
VALUES('Dune: Part Three','2026-12-18',7.2,'Science Fiction, Action, Adventure','English','Released'),
('King','2026-12-24',8.1,'Action, Thriller, Mystery','Hindi','Released');

-- Task 5 : Update both score and status in one UPDATE statement for a single movie using WHERE. --
update movies_sandbox
set score = 8.4, status = 'Released'
where names = 'Avengers: Doomsday';

-- Task 6 : Find all rows where orig_lang = 'Hindi' and score < 50 (preview with SELECT), then add +2.0 to their score using SET score = score + 2.0. --
select names,orig_lang,score from movies_sandbox where orig_lang = 'Hindi' and score < 50;
UPDATE movies_sandbox
SET score = score + 2.0;
where orig_lang = 'Hindi' and score < 50;

-- Hard --

-- Task 7 : Delete all movies from movies_sandbox where status is 'Canceled' or (score = 0 and revenue = 0). Preview the count with SELECT COUNT(*) first, then run the DELETE, then run SELECT COUNT(*) again to verify. --
SELECT COUNT(*) AS to_delete 
FROM movies_sandbox
WHERE status = 'Canceled' OR (score = 0 and revenue = 0);

DELETE FROM movies_sandbox
WHERE status = 'Canceled' OR (score = 0 and revenue = 0);

SELECT COUNT(*) AS no_profit_no_loss 
FROM movies_sandbox
WHERE status = 'Canceled' OR (score = 0 and revenue = 0);


-- Task 8 : Add a new column profit DECIMAL(15,2) using ALTER TABLE movies_sandbox ADD COLUMN profit DECIMAL(15,2);, then populate it for every row with UPDATE movies_sandbox SET profit = revenue - budget;. Finally, show the top 5 most profitable Avengers movies (WHERE names LIKE '%Avengers%' ORDER BY profit DESC LIMIT 5). --
ALTER TABLE movies_sandbox
ADD COLUMN profit DECIMAL(15,2);
UPDATE movies_sandbox
set profit = revenue - budget
WHERE profit IS NULL;
SELECT names, budget, revenue, profit FROM movies_sandbox
WHERE names LIKE '%Avengers%'
ORDER BY profit DESC 
LIMIT 5;
