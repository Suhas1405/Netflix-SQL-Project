-- Understand the Data
select * from netflix;
describe netflix;
select count(*) from netflix;
select distinct type from netflix;
select distinct rating from netflix;
select distinct country from netflix;

-- Data Cleaning
SET SQL_SAFE_UPDATES = 0;
UPDATE netflix
SET
    duration = rating,
    rating = NULL
WHERE rating LIKE '%min';
SET SQL_SAFE_UPDATES = 1;   -- where is not using primary key for update, to avoide wrong updates sql stops the query. Therefore it is used. 


-- null values 
SELECT
    SUM(show_id IS NULL) AS show_id_nulls,
    SUM(type IS NULL) AS type_nulls,
    SUM(title IS NULL) AS title_nulls,
    SUM(director IS NULL) AS director_nulls,
    SUM(cast IS NULL) AS cast_nulls,
    SUM(country IS NULL) AS country_nulls,
    SUM(date_added IS NULL) AS date_added_nulls,
    SUM(release_year IS NULL) AS release_year_nulls,
    SUM(rating IS NULL) AS rating_nulls,
    SUM(duration IS NULL) AS duration_nulls,
    SUM(listed_in IS NULL) AS listed_in_nulls,
    SUM(description IS NULL) AS description_nulls
FROM netflix;

-- duplicates
SELECT title, COUNT(*) AS cnt
FROM netflix
GROUP BY title
HAVING COUNT(*) > 1
ORDER BY cnt DESC;