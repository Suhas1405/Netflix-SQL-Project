-- Total Movies vs TV Shows 
select type,count(*) as total_titles
from netflix
group by type;

-- Percentage of Movies vs TV Shows
select type,
	count(*) as total_titles,
	round(count(*) * 100.0 / (select count(*) from netflix), 2) AS percentage
from netflix
group by type
order by total_titles;

-- Most Common Ratings 
select rating,count(*) as total_titles
from netflix
group by rating
order by total_titles desc;

-- titles released each year
select release_year,count(*) as total_titles
from netflix
group by release_year;

--  Top 10 Countries
select country,count(*) as total_titles
from netflix
group by country
order by total_titles desc
limit 10;

