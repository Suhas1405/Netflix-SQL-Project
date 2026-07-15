CREATE DATABASE netflix_db;

USE netflix_db;

CREATE TABLE netflix (
    show_id VARCHAR(10) PRIMARY KEY,
    type VARCHAR(20) NOT NULL,
    title VARCHAR(300) NOT NULL,
    director VARCHAR(300),
    `cast` TEXT,
    country VARCHAR(200),
    date_added VARCHAR(50),
    release_year INT NOT NULL,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in VARCHAR(300),
    description TEXT
);


SHOW GLOBAL VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;


LOAD DATA LOCAL INFILE 'C:/Users/SuhasG/Desktop/Projects/Netflix-SQL-Project/Dataset/netflix_titles.csv'
INTO TABLE netflix
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select count(*) from netflix;

select * from netflix;
DESCRIBE netflix;
