-- 1  Which are the Top 10 countries producing Netflix content?
select
    country,
    count(*) AS total_titles
from netflix
where country is not null
  and trim(country) <> ''
group  by country
order by total_titles desc
limit 10;


-- 2  Which are the Top 10 genres available on Netflix?
select
    listed_in,
    count(*) AS total_titles
from netflix
where listed_in is not null
  and trim(listed_in) <> ''
group  by listed_in
order by total_titles desc
limit 10;


-- 3  How has Netflix's content library grown over the years?
select
	release_year,
    count(*) as total_titles
from netflix
group by release_year
order by release_year;


-- 4  Which directors have released at least 5 titles on Netflix?
select
	director,
    count(*) as total_titles
from netflix
where director is not null and trim(director) != ''
group by director
having count(*)>=5
order by total_titles desc;


-- 5  Which month has the highest number of content additions?
select
	monthname(str_to_date(date_added,'%M %d, %Y')) as month,
    count(*) AS total_titles
from netflix
group by month
order by total_titles DESC;


-- 6  Rank the Top 10 directors based on the number of titles using DENSE_RANK().
 with director_count as(
 select director,count(*) as total_titles
 from netflix
 where director is not null
			and trim(director) != ''
 group by director
 )
 
 select
	dense_rank() over(order by total_titles desc) as directo_rank,
    director,
    total_titles
from director_count
limit 10;


-- 7  Find the longest movie released in each year using ROW_NUMBER().
with movie_duration as(
select title,
		release_year,
        duration,
       cast(replace(duration, ' min', '') as unsigned) as duration_minutes,
        row_number() over (
            partition by release_year
            order by cast(replace(duration, ' min', '') as unsigned) desc
        ) as rnk
from netflix
where type='Movie'
)

select title,release_year,duration
from movie_duration 
where rnk=1
order by release_year;


-- 8  Calculate the Year-over-Year (YoY) growth of Netflix content using LAG().
 with yearly_content as(
 select
	release_year,
    count(*) as total_titles
from netflix
group by release_year
)

select
	release_year,
    total_titles,
    lag(total_titles) over(order by release_year) as previous_year,
    round(
        ((total_titles - lag(total_titles) over (order by release_year))
        / lag(total_titles) over (order by release_year)) * 100,2
    ) as yoy_growth_percentage
from yearly_content
order by release_year;


-- 9  For each content rating, identify the country contributing the highest number of titles using PARTITION BY.
with country_rating as(
select 
	rating,
    country,
    count(*) as total_titles,
    row_number() over(partition by rating
					order by count(*) desc) as rnk
from netflix
where rating is not null
	and country is not null
    and trim(country) != ''
group by rating,country
)

select 
	rating,
    country,
    total_titles
from country_rating
where rnk=1
order by rating;


-- 10  Build a Netflix KPI Dashboard using CTEs (Total Titles, Movies, TV Shows, Countries, Genres, Latest Release Year, Average Movie Duration).
SELECT
    COUNT(*) AS total_titles,

    SUM(CASE
            WHEN type = 'Movie' THEN 1
            ELSE 0
        END) AS total_movies,

    SUM(CASE
            WHEN type = 'TV Show' THEN 1
            ELSE 0
        END) AS total_tv_shows,

    COUNT(DISTINCT country) AS total_countries,

    COUNT(DISTINCT director) AS total_directors,

    MAX(release_year) AS latest_release_year,

    ROUND(
        AVG(
            CASE
                WHEN type = 'Movie'
                THEN CAST(REPLACE(duration, ' min', '') AS UNSIGNED)
            END
        ),
        2
    ) AS avg_movie_duration
FROM netflix;