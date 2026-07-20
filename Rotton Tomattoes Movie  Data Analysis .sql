CREATE DATABASE RottenTomatoesdb; 
USE RottenTomatoesdb;
SHOW VARIABLES LIKE 'local_infile';
SHOW VARIABLES LIKE 'secure_file_priv';
SHOW CREATE TABLE movies_stage;

ALTER TABLE movies_stage
MODIFY directors VARCHAR(1000);

SHOW COLUMNS FROM movies_stage LIKE 'directors';
ALTER TABLE movies_stage
MODIFY movie_title VARCHAR(500),
MODIFY movie_info TEXT,
MODIFY critics_consensus TEXT,
MODIFY content_rating VARCHAR(50),
MODIFY genre TEXT,
MODIFY directors TEXT,
MODIFY writers TEXT,
MODIFY `cast` TEXT,
MODIFY studio_name VARCHAR(255),
MODIFY tomatometer_status VARCHAR(50),
MODIFY release_month VARCHAR(20),
MODIFY release_quarter VARCHAR(20),
MODIFY runtime_category VARCHAR(50),
MODIFY audience_rating_category VARCHAR(50),
MODIFY tomatometer_grade VARCHAR(10),
MODIFY popular_movie VARCHAR(10),
MODIFY decade VARCHAR(20),
MODIFY streaming_available VARCHAR(10),
MODIFY weekend_release VARCHAR(10);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Rotten Tomatoes Movies data.csv'
INTO TABLE movies_stage
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
@movie_title,
@movie_info,
@critics_consensus,
@content_rating,
@genre,
@directors,
@writers,
@cast,
@in_theaters_date,
@on_streaming_date,
@runtime_in_minutes,
@studio_name,
@tomatometer_status,
@tomatometer_rating,
@tomatometer_count,
@audience_rating,
@audience_count,
@release_year,
@release_month,
@release_quarter,
@movie_age,
@runtime_category,
@audience_rating_category,
@tomatometer_grade,
@critics_vs_audience_difference,
@runtime_hours,
@popular_movie,
@genre_count,
@director_count,
@decade,
@streaming_available,
@weekend_release
)
SET
movie_title = NULLIF(TRIM(@movie_title), ''),
movie_info = NULLIF(TRIM(@movie_info), ''),
critics_consensus = NULLIF(TRIM(@critics_consensus), ''),
content_rating = NULLIF(TRIM(@content_rating), ''),
genre = NULLIF(TRIM(@genre), ''),
directors = NULLIF(TRIM(@directors), ''),
writers = NULLIF(TRIM(@writers), ''),
`cast` = NULLIF(TRIM(@cast), ''),
in_theaters_date = IF(TRIM(@in_theaters_date)='',NULL,STR_TO_DATE(TRIM(@in_theaters_date),'%d-%m-%Y')),
on_streaming_date = IF(TRIM(@on_streaming_date)='',NULL,STR_TO_DATE(TRIM(@on_streaming_date),'%d-%m-%Y')),
runtime_in_minutes = NULLIF(TRIM(@runtime_in_minutes), ''),
studio_name = NULLIF(TRIM(@studio_name), ''),
tomatometer_status = NULLIF(TRIM(@tomatometer_status), ''),
tomatometer_rating = NULLIF(TRIM(@tomatometer_rating), ''),
tomatometer_count = NULLIF(TRIM(@tomatometer_count), ''),
audience_rating = NULLIF(TRIM(@audience_rating), ''),
audience_count = NULLIF(TRIM(@audience_count), ''),
release_year = NULLIF(TRIM(@release_year), ''),
release_month = NULLIF(TRIM(@release_month), ''),
release_quarter = NULLIF(TRIM(@release_quarter), ''),
movie_age = NULLIF(TRIM(@movie_age), ''),
runtime_category = NULLIF(TRIM(@runtime_category), ''),
audience_rating_category = NULLIF(TRIM(@audience_rating_category), ''),
tomatometer_grade = NULLIF(TRIM(@tomatometer_grade), ''),
critics_vs_audience_difference = NULLIF(TRIM(@critics_vs_audience_difference), ''),
runtime_hours = NULLIF(TRIM(@runtime_hours), ''),
popular_movie = NULLIF(TRIM(@popular_movie), ''),
genre_count = NULLIF(TRIM(@genre_count), ''),
director_count = NULLIF(TRIM(@director_count), ''),
decade = NULLIF(TRIM(@decade), ''),
streaming_available = NULLIF(TRIM(@streaming_available), ''),
weekend_release = NULLIF(TRIM(@weekend_release), '');


CREATE TABLE movies (
movie_title VARCHAR(500),
movie_info TEXT,
critics_consensus TEXT,
content_rating VARCHAR(50),
genre TEXT,
directors TEXT,
writers TEXT,
`cast` TEXT,
in_theaters_date DATE,
on_streaming_date DATE,
runtime_in_minutes INT,
studio_name VARCHAR(255),
tomatometer_status VARCHAR(50),
tomatometer_rating INT,
tomatometer_count INT,
audience_rating INT,
audience_count INT,
release_year INT,
release_month VARCHAR(20),
release_quarter VARCHAR(10),
movie_age INT,
runtime_category VARCHAR(30),
audience_rating_category VARCHAR(30),
tomatometer_grade VARCHAR(10),
critics_vs_audience_difference INT,
runtime_hours DECIMAL(5,2),
popular_movie VARCHAR(10),
genre_count INT,
director_count INT,
decade VARCHAR(20),
streaming_available VARCHAR(10),
weekend_release VARCHAR(10)
);
-----------------------------------------------------------------------------------------
-- ------------ Rotten Tomatoes Movies Data analyze -------------------------------------
------------------------------------------------------------------------------------------

-- Remove duplicate movies ===========
SELECT movie_title,
COUNT(*)
FROM movies_stage
GROUP BY movie_title
HAVING COUNT(*)>1;

-- Missing Values ===========
SELECT
SUM(movie_title IS NULL),
SUM(genre IS NULL),
SUM(directors IS NULL),
SUM(runtime_in_minutes IS NULL)
FROM movies_stage;

-- Display All Records =============

SELECT *
 FROM movies_stage;
 
 -- Total Number of Movies ----------------------
SELECT COUNT(*) AS Total_Movies
FROM movies_stage;

-- Find duplicate movie titles --------------------
SELECT movie_title, COUNT(*) AS total
FROM movies_stage
GROUP BY movie_title
HAVING COUNT(*) > 1;

--  movie_title & movie_info   ********************************

-- specific movie =
-- Avatar 
SELECT *
FROM movies_stage
WHERE movie_title = 'Avatar';

-- movie information
SELECT movie_title, movie_info
FROM movies_stage;

-- Find movies with missing information
SELECT movie_title
FROM movies_stage
WHERE movie_info IS NULL
   OR movie_info = '';
   
   -- Search for a keyword in movie information #######
   -- Comedy movies 
SELECT movie_title, movie_info
FROM movies_stage
WHERE movie_info LIKE '%comedy%';

-- Action movies 
SELECT movie_title, movie_info
FROM movies_stage
WHERE movie_info LIKE '%action%';

-- Find movies containing a word   ########
--  "Love"
SELECT movie_title
FROM movies_stage
WHERE movie_title LIKE '%Love%';

-- "Life"
SELECT
    movie_title
FROM movies_stage
WHERE movie_title LIKE '%Life%';

--  "Night"
SELECT
    movie_title
FROM movies_stage
WHERE movie_title LIKE '%Night%';

-- "War"
SELECT
    movie_title
FROM movies_stage
WHERE movie_title LIKE '%War%';

--  "King"
SELECT
    movie_title
FROM movies_stage
WHERE movie_title LIKE '%King%';

-- Length of each movie description ( in min )
SELECT
    movie_title,
    LENGTH(movie_info) AS description_length
FROM movies_stage
ORDER BY description_length DESC;

-- Count movies with descriptions (in min)

SELECT COUNT(*) AS movies_with_info
FROM movies_stage
WHERE movie_info IS NOT NULL
  AND movie_info <> '';

-- Content_rating     *************************

-- ^^^^^^^^^^^^ Display Content rating ^^^^^^^^^^^^^^^^^
SELECT
    content_rating
FROM movies_stage;

-- Count movies by content rating
SELECT
    content_rating,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY content_rating
ORDER BY total_movies DESC;

-- Display movie title and content rating
SELECT
    movie_title,
    content_rating
FROM movies_stage;

-- Find movies rated PG -- 
SELECT
    movie_title,
    content_rating
FROM movies_stage
WHERE content_rating = 'PG';

-- Find movies rated PG-13 --
SELECT
    movie_title,
    content_rating
FROM movies_stage
WHERE content_rating = 'PG-13';

-- Find R-rated movies -- 
SELECT
    movie_title,
    content_rating
FROM movies_stage
WHERE content_rating = 'R';

-- Average critics rating by content rating
SELECT
    content_rating,
    ROUND(AVG(tomatometer_rating),2) AS avg_critics_rating
FROM movies_stage
GROUP BY content_rating
ORDER BY avg_critics_rating DESC;

-- Average audience rating by content rating 
SELECT
    content_rating,
    ROUND(AVG(audience_rating),2) AS avg_audience_rating
FROM movies_stage
GROUP BY content_rating
ORDER BY avg_audience_rating DESC;

--  Highest-rated movie in each content rating
SELECT
    content_rating,
    MAX(tomatometer_rating) AS highest_rating
FROM movies_stage
GROUP BY content_rating;

--  Critics_consensus *****************************

--  Display movie title and critics' consensus
SELECT
    movie_title,
    critics_consensus
FROM movies_stage;

-- Find movies with missing critics' consensus
SELECT
    movie_title
FROM movies_stage
WHERE critics_consensus IS NULL
   OR critics_consensus = '';
   
-- Search for a keyword in critics' consensus
SELECT
    movie_title,
    critics_consensus
FROM movies_stage
WHERE critics_consensus LIKE '%funny%';



--  Count movies that have a critics' consensus 
SELECT
    COUNT(*) AS total_movies
FROM movies_stage
WHERE critics_consensus IS NOT NULL
  AND critics_consensus <> '';
  
--  Average critics' consensus length ( IN MIN)
SELECT
    ROUND(AVG(LENGTH(critics_consensus)),2) AS average_consensus_length
FROM movies_stage;


-- Movies where critics mention "action"
SELECT
    movie_title,
    critics_consensus
FROM movies_stage
WHERE critics_consensus LIKE '%action%';

-- Analysis by Gerner ********************************

-- Count movies by genre
SELECT
    genre,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY genre
ORDER BY total_movies DESC;

--  Display movie title and genre
SELECT
    movie_title,
    genre
FROM movies_stage;

-- Count movies by genre
SELECT
    genre,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY genre
ORDER BY total_movies DESC;

-- Find movies by Genre ------
--  Comedy movies ^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Comedy%';

-- Action movies ^^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Action%';

-- Classics movies  ^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Classics%';

-- Romance movies  ^^^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Romance'; 

-- Suspense movies ^^^^^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Suspense%';

-- Drama movies  ^^^^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Drama%';

-- Action&Adventure Movies   ^^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Action & Adventure%';

-- Horror Movies  ^^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Horror%';

-- Art Movies   ^^^^^^^^^^^
SELECT 
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Art%';

-- Mystery & Suspense Movies   ^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Myatery & Suspense%';

-- Art House  movies  ^^^^^^^^^^^^
SELECT
    movie_title,
    genre
FROM movies_stage
WHERE genre LIKE '%Art House%';

-- Top 10 genres by average critics rating
SELECT
    genre,
    ROUND(AVG(tomatometer_rating),2) AS avg_critics_rating
FROM movies_stage
GROUP BY genre
ORDER BY avg_critics_rating DESC
LIMIT 10;

-- Number of genres available
SELECT
    COUNT(DISTINCT genre) AS total_genres
FROM movies_stage;

-- Movies with missing genre
SELECT
    movie_title
FROM movies_stage
WHERE genre IS NULL
   OR genre = '';

-- Director Analysis ********************************

-- Display movie title and director
SELECT
    movie_title,
    directors
FROM movies_stage;

--  Count movies directed by each director
SELECT
    directors,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY directors
ORDER BY total_movies DESC;

-- Top 10 directors with the most movies
SELECT
    directors,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY directors
ORDER BY total_movies DESC
LIMIT 10;

-- Average critics' rating by director
SELECT
    directors,
    ROUND(AVG(tomatometer_rating),2) AS avg_critics_rating
FROM movies_stage
GROUP BY directors
HAVING COUNT(*) >= 2
ORDER BY avg_critics_rating DESC;


-- Average audience rating by director
SELECT
    directors,
    ROUND(AVG(audience_rating),2) AS avg_audience_rating
FROM movies_stage
GROUP BY directors
HAVING COUNT(*) >= 2
ORDER BY avg_audience_rating DESC;

--  Director with the highest-rated movie
SELECT
    directors,
    movie_title,
    tomatometer_rating
FROM movies_stage
ORDER BY tomatometer_rating DESC
LIMIT 10;

-- Directors with more than 5 movies
SELECT
    directors,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY directors
HAVING COUNT(*) > 5
ORDER BY total_movies DESC;

--  Find movies of directors ' s name -----------
--  Steven Spielberg ^^^^^^^^^^^^
SELECT
    movie_title,
    directors
FROM movies_stage
WHERE directors LIKE '%Steven Spielberg%';

-- Alfred Hitchcock ^^^^^^^^^^^^^^
SELECT
    movie_title,
    directors
FROM movies_stage
WHERE directors LIKE '%Alfred Hitchcock%';

--  Blake Edwards  ^^^^^^^^^^^^^^^^^^^^^^^^^^
SELECT
    movie_title,
    directors
FROM movies_stage
WHERE directors LIKE '%Blake Edwards%';

-- Peter Hyams ^^^^^^^^^^^^^^^^^^^^
SELECT
    movie_title,
    directors
FROM movies_stage
WHERE directors LIKE '%Peter Hyams%';

--  Jean-Luc Godard ^^^^^^^^^^^^^^^^^^^^
SELECT
    movie_title,
    directors
FROM movies_stage
WHERE directors LIKE '% Jean-Luc Godard%';

-- Charles Sturridge ^^^^^^^^^^^^^^^^^^
SELECT
    movie_title,
    directors
FROM movies_stage
WHERE directors LIKE '%Charles Sturridge%';

-- Movies with multiple directors
SELECT
    movie_title,
    directors
FROM movies_stage
WHERE directors LIKE '%,%';

-- Directors's movies  average rating > 80
SELECT
    directors,
    ROUND(AVG(tomatometer_rating),2) AS avg_rating
FROM movies_stage
GROUP BY directors
HAVING AVG(tomatometer_rating) > 80
ORDER BY avg_rating DESC;

-- Directors highest audience count 
SELECT
    directors,
    SUM(audience_count) AS total_audience
FROM movies_stage
GROUP BY directors
ORDER BY total_audience DESC
LIMIT 10;

-- Writers Analysis ********************************
-- Display movie title and writers
SELECT
    movie_title,
    writers
FROM movies_stage;

--  movies written by each writer
SELECT
    writers,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY writers
ORDER BY total_movies DESC;

-- Top 10 writers with the most movies
SELECT
    writers,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY writers
ORDER BY total_movies DESC
LIMIT 10;

-- Average critics' rating by writer
SELECT
    writers,
    ROUND(AVG(tomatometer_rating),2) AS avg_critics_rating
FROM movies_stage
GROUP BY writers
HAVING COUNT(*) >= 2
ORDER BY avg_critics_rating DESC;

-- Average audience rating by writer
SELECT
    writers,
    ROUND(AVG(audience_rating),2) AS avg_audience_rating
FROM movies_stage
GROUP BY writers
HAVING COUNT(*) >= 2
ORDER BY avg_audience_rating DESC;

-- Top-rated movies by writers
SELECT
    writers,
    movie_title,
    tomatometer_rating
FROM movies_stage
ORDER BY tomatometer_rating DESC
LIMIT 10;

-- Writers with more than 5 movies
SELECT
    writers,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY writers
HAVING COUNT(*) > 5
ORDER BY total_movies DESC;

-- Find movies of Writer' s name -----------
-- Christopher Nolan ^^^^^^^^^^^^^^^
SELECT
    movie_title,
    writers
FROM movies_stage
WHERE writers LIKE '%Christopher Nolan%';

-- Steve Taylor
SELECT
    movie_title,
    writers
FROM movies_stage
WHERE writers LIKE '%Steve Taylor%';
--
SELECT
    movie_title,
    writers
FROM movies_stage
WHERE writers LIKE '%Christopher Nolan%';
-- Phil Alden Robinson
SELECT
    movie_title,
    writers
FROM movies_stage
WHERE writers LIKE '%Phil Alden Robinson%';


-- Cast Analysis **************************
-- Display movie title & cast
SELECT
    movie_title,
    `cast`
FROM movies_stage;


-- Movies by Cast Mewmber
-- Tom Hanks ^^^^^^^^^^^^^
SELECT
    movie_title,
    `cast`
FROM movies_stage
WHERE `cast` LIKE '%Tom Hanks%';

-- Leonardo DiCaprio ^^^^^^^^^^^^^^
SELECT
    movie_title,
    `cast`
FROM movies_stage
WHERE `cast` LIKE '%Leonardo DiCaprio%';

-- Scarlett Johansson ^^^^^^^^^^^^^^^
SELECT
    movie_title,
    `cast`
FROM movies_stage
WHERE `cast` LIKE '%Scarlett Johansson%';

-- Tom Cruise  ^^^^^^^^^^^^^^^^^^^^^^
SELECT
    movie_title,
    `cast`
FROM movies_stage
WHERE `cast` LIKE '%Tom Cruise%';

-- Top-rated movies with their cast
SELECT
    movie_title,
    `cast`,
    tomatometer_rating,
    audience_rating
FROM movies_stage
ORDER BY tomatometer_rating DESC, audience_rating DESC
LIMIT 20;

--  in_theaters_date  Anaylsis ***********************************
-- movie title and theater release date
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage;

-- Movies released after 2015
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
WHERE in_theaters_date >= '2015-01-01';

-- Movies released before 2000
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
WHERE in_theaters_date < '2000-01-01';

-- Number of movies released each year
SELECT
    YEAR(in_theaters_date) AS release_year,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY YEAR(in_theaters_date)
ORDER BY release_year;

--  Number of movies released each month
SELECT
    MONTHNAME(in_theaters_date) AS release_month,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY MONTHNAME(in_theaters_date)
ORDER BY total_movies DESC;

-- Movies released on Friday
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
WHERE DAYNAME(in_theaters_date) = 'Friday';

-- Movies released on Friday
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
WHERE DAYNAME(in_theaters_date) = 'Friday';

-- Movies released on weekends
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
WHERE DAYNAME(in_theaters_date) IN ('Saturday','Sunday');

-- Oldest movie in the dataset
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
ORDER BY in_theaters_date
LIMIT 1;

--  Newest movie in the dataset
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
ORDER BY in_theaters_date DESC
LIMIT 1;

-- Movies released in December
SELECT
    movie_title,
    in_theaters_date
FROM movies_stage
WHERE MONTH(in_theaters_date) = 12;

-- Count movies released each quarter
SELECT
    QUARTER(in_theaters_date) AS quarter,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY QUARTER(in_theaters_date)
ORDER BY quarter;

-- Average critics rating by release year
SELECT
    YEAR(in_theaters_date) AS release_year,
    ROUND(AVG(tomatometer_rating),2) AS avg_critics_rating
FROM movies_stage
GROUP BY YEAR(in_theaters_date)
ORDER BY release_year;

-- Top 10 years with the most movie releases
SELECT
    YEAR(in_theaters_date) AS release_year,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY YEAR(in_theaters_date)
ORDER BY total_movies DESC
LIMIT 10;

-- on_streaming_date Analysis  (OTT) **************************************
-- movie title and streaming date
SELECT
    movie_title,
    on_streaming_date
FROM movies_stage;

-- Movies available on streaming (OTT)
SELECT
    movie_title,
    on_streaming_date
FROM movies_stage
WHERE on_streaming_date IS NOT NULL;

-- Movies not available on streaming (OTT)
SELECT
    movie_title
FROM movies_stage
WHERE on_streaming_date IS NULL;

-- movies added to streaming (OTT) each year
SELECT
    YEAR(on_streaming_date) AS streaming_year,
    COUNT(*) AS total_movies
FROM movies_stage
WHERE on_streaming_date IS NOT NULL
GROUP BY YEAR(on_streaming_date)
ORDER BY streaming_year;

-- No of movies added each month
SELECT
    MONTHNAME(on_streaming_date) AS streaming_month,
    COUNT(*) AS total_movies
FROM movies_stage
WHERE on_streaming_date IS NOT NULL
GROUP BY MONTHNAME(on_streaming_date)
ORDER BY total_movies DESC;

-- Movies released on streaming  (OTT)in 2020
SELECT
    movie_title,
    on_streaming_date
FROM movies_stage
WHERE YEAR(on_streaming_date) = 2020;

-- Movies released on streaming  (OTT)in 2017
SELECT
    movie_title,
    on_streaming_date
FROM movies_stage
WHERE YEAR(on_streaming_date) = 2017;

-- Earliest movie available on streaming
SELECT
    movie_title,
    on_streaming_date
FROM movies_stage
WHERE on_streaming_date IS NOT NULL
ORDER BY on_streaming_date
LIMIT 1;

-- Latest movie available on streaming
SELECT
    movie_title,
    on_streaming_date
FROM movies_stage
WHERE on_streaming_date IS NOT NULL
ORDER BY on_streaming_date DESC
LIMIT 1;

-- Movies released on streaming in December
SELECT
    movie_title,
    on_streaming_date
FROM movies_stage
WHERE MONTH(on_streaming_date) = 12;

--  Movies streamed by quarter
SELECT
    QUARTER(on_streaming_date) AS quarter,
    COUNT(*) AS total_movies
FROM movies_stage
WHERE on_streaming_date IS NOT NULL
GROUP BY QUARTER(on_streaming_date)
ORDER BY quarter;

-- Movies that reached streaming within 90 days
SELECT
    movie_title,
    DATEDIFF(on_streaming_date, in_theaters_date) AS days_to_streaming
FROM movies_stage
WHERE in_theaters_date IS NOT NULL
  AND on_streaming_date IS NOT NULL
  AND DATEDIFF(on_streaming_date, in_theaters_date) <= 90;

-- runtime_in_minutes


-- movie title and runtime
SELECT
    movie_title,
    runtime_in_minutes
FROM movies_stage;

-- longest movie
SELECT
    movie_title,
    runtime_in_minutes
FROM movies_stage
ORDER BY runtime_in_minutes DESC
LIMIT 1;
--  shortest movie
SELECT
    movie_title,
    runtime_in_minutes
FROM movies_stage
ORDER BY runtime_in_minutes ASC
LIMIT 1;

-- Movies longer than 120 min
SELECT
    movie_title,
    runtime_in_minutes
FROM movies_stage
WHERE runtime_in_minutes > 120;

-- Movies  shorter than 90 min
SELECT
    movie_title,
    runtime_in_minutes
FROM movies_stage
WHERE runtime_in_minutes < 90;

-- genre
SELECT
    genre,
    SUM(runtime_in_minutes) AS total_runtime
FROM movies_stage
GROUP BY genre
ORDER BY total_runtime DESC;

-- Longest movie in each genre
SELECT *
FROM
(
    SELECT
        genre,
        movie_title,
        runtime_in_minutes,
        ROW_NUMBER() OVER
        (
            PARTITION BY genre
            ORDER BY runtime_in_minutes DESC
        ) AS rn
    FROM movies_stage
) AS ranked
WHERE rn = 1;

-- studio_name  Analysis ****************

-- movie title and studio
SELECT
    movie_title,
    studio_name
FROM movies_stage;

-- movies produced by each studio
SELECT
    studio_name,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY studio_name
ORDER BY total_movies DESC;

-- Top 10 studios with the most movies
SELECT
    studio_name,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY studio_name
ORDER BY total_movies DESC
LIMIT 10;

-- Studios with more than 10 movies
SELECT
    studio_name,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY studio_name
HAVING COUNT(*) > 10
ORDER BY total_movies DESC;

-- Top studios by audience count
SELECT
    studio_name,
    SUM(audience_count) AS total_audience
FROM movies_stage
GROUP BY studio_name
ORDER BY total_audience DESC
LIMIT 10;

-- Studios with perfect-rated movies
SELECT
    studio_name,
    movie_title,
    tomatometer_rating
FROM movies_stage
WHERE tomatometer_rating = 100;


-- Studios with perfect-rated movies
SELECT
    studio_name,
    movie_title,
    tomatometer_rating
FROM movies_stage
WHERE tomatometer_rating = 100;

-- Studios with missing names ( no ames )
SELECT
    movie_title
FROM movies_stage
WHERE studio_name IS NULL
   OR studio_name = '';


-- tomatometer_rating Analysis 

-- movie title and Tomatometer rating
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage;

-- Top 10 highest-rated movies
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage
ORDER BY tomatometer_rating DESC
LIMIT 10;

-- Top 10 lowest-rated movies
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage
ORDER BY tomatometer_rating ASC
LIMIT 10;

-- Average Tomatometer rating
SELECT
    ROUND(AVG(tomatometer_rating),2) AS average_rating
FROM movies_stage;

--  Highest Tomatometer rating
SELECT
    MAX(tomatometer_rating) AS highest_rating
FROM movies_stage;

-- Lowest Tomatometer rating
SELECT
    MIN(tomatometer_rating) AS lowest_rating
FROM movies_stage;

-- %% of Fresh and Rotten movies
SELECT
ROUND(SUM(CASE WHEN tomatometer_rating >= 60 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS fresh_percentage,
ROUND(SUM(CASE WHEN tomatometer_rating < 60 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS rotten_percentage
FROM movies_stage;

-- Rating categories
SELECT
CASE
    WHEN tomatometer_rating >= 90 THEN 'Excellent'
    WHEN tomatometer_rating >= 75 THEN 'Very Good'
    WHEN tomatometer_rating >= 60 THEN 'Good'
    WHEN tomatometer_rating >= 40 THEN 'Average'
    ELSE 'Poor'
END AS rating_category,
COUNT(*) AS total_movies
FROM movies_stage
GROUP BY rating_category;

-- 18. Top-rated movie for each release year
SELECT *
FROM (
    SELECT
        movie_title,
        release_year,
        tomatometer_rating,
        ROW_NUMBER() OVER (
            PARTITION BY release_year
            ORDER BY tomatometer_rating DESC
        ) AS rn
    FROM movies_stage
) ranked
WHERE rn = 1;

-- tomatometer_count analysis ***********************************
-- movie title and Tomatometer review count
SELECT
    movie_title,
    tomatometer_count
FROM movies_stage;

-- Top 10 movies ( most critic reviews )
SELECT
    movie_title,
    tomatometer_count
FROM movies_stage
ORDER BY tomatometer_count DESC
LIMIT 10;

-- Top 10 movies ( fewest critic reviews )
SELECT
    movie_title,
    tomatometer_count
FROM movies_stage
WHERE tomatometer_count IS NOT NULL
ORDER BY tomatometer_count ASC
LIMIT 10;

-- Max critic reviews
SELECT
    MAX(tomatometer_count) AS maximum_reviews
FROM movies_stage;

-- Min critic reviews
SELECT
    MIN(tomatometer_count) AS minimum_reviews
FROM movies_stage;

-- Top movie by critic reviews in each release year
SELECT *
FROM (
    SELECT
        release_year,
        movie_title,
        tomatometer_count,
        ROW_NUMBER() OVER (
            PARTITION BY release_year
            ORDER BY tomatometer_count DESC
        ) AS rn
    FROM movies_stage
) ranked
WHERE rn = 1;

-- audience_rating Analysis ******************************
-- movie title and audience rating
SELECT
    movie_title,
    audience_rating
FROM movies_stage;

-- Top 10 highest audience-rated movies
SELECT
    movie_title,
    audience_rating
FROM movies_stage
ORDER BY audience_rating DESC
LIMIT 10;

-- Top 10 lowest audience-rated movies
SELECT
    movie_title,
    audience_rating
FROM movies_stage
ORDER BY audience_rating ASC
LIMIT 10;

--  Average audience rating
SELECT
    ROUND(AVG(audience_rating),2) AS average_audience_rating
FROM movies_stage;

-- Highest audience rating
SELECT
    MAX(audience_rating) AS highest_rating
FROM movies_stage;

-- Lowest audience rating
SELECT
    MIN(audience_rating) AS lowest_rating
FROM movies_stage;

-- Rating
SELECT
    MIN(audience_rating) AS minimum_rating,
    MAX(audience_rating) AS maximum_rating,
    ROUND(AVG(audience_rating),2) AS average_rating
FROM movies_stage;

-- Audience rating categories
SELECT
CASE
    WHEN audience_rating >= 90 THEN 'Excellent'
    WHEN audience_rating >= 75 THEN 'Very Good'
    WHEN audience_rating >= 60 THEN 'Good'
    WHEN audience_rating >= 40 THEN 'Average'
    ELSE 'Poor'
END AS rating_category,
COUNT(*) AS total_movies
FROM movies_stage
GROUP BY rating_category;


-- Tomatometer_status vs Tomatometer_rating vs Tomatometer_count  *******************

-- movie title with Tomatometer details
SELECT
    movie_title,
    tomatometer_status,
    tomatometer_rating,
    tomatometer_count
FROM movies_stage;

-- critic reviews by status
SELECT
    tomatometer_status,
    SUM(tomatometer_count) AS total_reviews
FROM movies_stage
GROUP BY tomatometer_status;

-- Fresh movies !!!!!!!!!!!!!!!!!!!!!!!
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage
WHERE tomatometer_status='Fresh';

-- Rotten movies !!!!!!!!!!!!
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage
WHERE tomatometer_status='Rotten';

-- Certified Fresh movies !!!!!!!!!!!!!!!
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage
WHERE tomatometer_status='Certified Fresh';

-- Top 10 Fresh movies
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage
WHERE tomatometer_status='Fresh'
ORDER BY tomatometer_rating DESC
LIMIT 10;

-- Top 10 Rotten movies
SELECT
    movie_title,
    tomatometer_rating
FROM movies_stage
WHERE tomatometer_status='Rotten'
ORDER BY tomatometer_rating ASC
LIMIT 10;


-- audience_count aA nayisi ***************************

-- movie title and audience count
SELECT
    movie_title,
    audience_count
FROM movies_stage;

-- Top 10 most popular movies
SELECT
    movie_title,
    audience_count
FROM movies_stage
ORDER BY audience_count DESC
LIMIT 10;

-- Top 10 least popular movies
SELECT
    movie_title,
    audience_count
FROM movies_stage
WHERE audience_count IS NOT NULL
ORDER BY audience_count ASC
LIMIT 10;

-- Total audience 
SELECT
    SUM(audience_count) AS total_audience
FROM movies_stage;
--  Average audience 
SELECT
    ROUND(AVG(audience_count),2) AS average_audience
FROM movies_stage;

-- Maximum audience 
SELECT
    MAX(audience_count) AS highest_audience
FROM movies_stage;
-- Minimum audience 
SELECT
    MIN(audience_count) AS lowest_audience
FROM movies_stage;

-- Movies audience ---------
-- 1 million ^^^^^^^^^^^^^^^^^^^
SELECT
    movie_title,
    audience_count
FROM movies_stage
WHERE audience_count > 1000000
ORDER BY audience_count DESC;

-- 10,000 ^^^^^^^^^^^^^^^^^^^^^^^
SELECT
    movie_title,
    audience_count
FROM movies_stage
WHERE audience_count < 10000;

-- Audience  categories
SELECT
CASE
    WHEN audience_count >= 1000000 THEN '1M+ Audience'
    WHEN audience_count >= 500000 THEN '500K - 999K'
    WHEN audience_count >= 100000 THEN '100K - 499K'
    WHEN audience_count >= 10000 THEN '10K - 99K'
    ELSE 'Below 10K'
END AS audience_category,
COUNT(*) AS total_movies
FROM movies_stage
GROUP BY audience_category;

-- audience_count vs audience_rating **************************

SELECT
    movie_title,
    audience_rating,
    audience_count
FROM movies_stage
ORDER BY audience_count DESC;

-- Top 10 movies (highest audience count & critics rating ) ***********************************************************
SELECT
    movie_title,
    audience_count,
    tomatometer_rating
FROM movies_stage
ORDER BY audience_count DESC,
         tomatometer_rating DESC
LIMIT 10;

--  Top 10 studios ( total audience )
SELECT
    studio_name,
    SUM(audience_count) AS total_audience
FROM movies_stage
GROUP BY studio_name
ORDER BY total_audience DESC
LIMIT 10;


-- Audience Rating vs Audience Count ( Popuolartfdy ) ***************************
SELECT
    movie_title,
    audience_rating,
    audience_count,
    CASE
        WHEN audience_count > 1000000 THEN 'Blockbuster'
        WHEN audience_count > 500000 THEN 'Hit'
        WHEN audience_count > 100000 THEN 'Popular'
        ELSE 'Average'
    END AS popularity_level
FROM movies_stage
ORDER BY audience_count DESC;

-- movie_age ANAYALIS ********************************.

--  movie title and movie age
SELECT
    movie_title,
    movie_age
FROM movies_stage;

-- Average movie age
SELECT
    ROUND(AVG(movie_age), 2) AS average_movie_age
FROM movies_stage;

--  Oldest 10 movies ----
SELECT
    movie_title,
    movie_age
FROM movies_stage
ORDER BY movie_age DESC
LIMIT 10;

-- Newest 10 movies --------
SELECT
    movie_title,
    movie_age
FROM movies_stage
ORDER BY movie_age ASC
LIMIT 10;

-- Movie age categories
SELECT
    CASE
        WHEN movie_age <= 5 THEN '0-5 Years'
        WHEN movie_age <= 10 THEN '6-10 Years'
        WHEN movie_age <= 20 THEN '11-20 Years'
        ELSE 'More than 20 Years'
    END AS age_category,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY age_category
ORDER BY total_movies DESC;

-- Runtime_category column analiysys  **************************************

-- runtime category 
SELECT
    movie_title,
    runtime_in_minutes,
    CASE
        WHEN runtime_in_minutes < 90 THEN 'Short'
        WHEN runtime_in_minutes BETWEEN 90 AND 120 THEN 'Medium'
        ELSE 'Long'
    END AS runtime_category
FROM movies_stage;

-- movies in each runtime category
SELECT
    CASE
        WHEN runtime_in_minutes < 90 THEN 'Short'
        WHEN runtime_in_minutes BETWEEN 90 AND 120 THEN 'Medium'
        ELSE 'Long'
    END AS runtime_category,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY runtime_category;

-- Average Tomatometer rating ( runtime  ) 
SELECT
    CASE
        WHEN runtime_in_minutes < 90 THEN 'Short'
        WHEN runtime_in_minutes BETWEEN 90 AND 120 THEN 'Medium'
        ELSE 'Long'
    END AS runtime_category,
    ROUND(AVG(tomatometer_rating),2) AS average_rating
FROM movies_stage
GROUP BY runtime_category;

--  Average Audience rating ( runtime category )
SELECT
    CASE
        WHEN runtime_in_minutes < 90 THEN 'Short'
        WHEN runtime_in_minutes BETWEEN 90 AND 120 THEN 'Medium'
        ELSE 'Long'
    END AS runtime_category,
    ROUND(AVG(audience_rating),2) AS average_rating
FROM movies_stage
GROUP BY runtime_category;

-- CASE ^^^^^^^^^^^^^^^
-- Serch movies by running time 
-- long movies 
SELECT
    movie_title,
    runtime_in_minutes,
    CASE
        WHEN runtime_in_minutes < 90 THEN 'Short'
        WHEN runtime_in_minutes BETWEEN 90 AND 120 THEN 'Medium'
        ELSE 'Long'
    END AS runtime_category
FROM movies_stage
HAVING runtime_category = 'Long';

 --  Short  --------
SELECT
    movie_title,
    runtime_in_minutes,
    CASE
        WHEN runtime_in_minutes > 90 THEN 'Short'
        WHEN runtime_in_minutes BETWEEN 90 AND 120 THEN 'Medium'
        ELSE 'Long'
    END AS runtime_category
FROM movies_stage
HAVING runtime_category = 'Short';

-- Critics vs Audience difference  ************************

--  movie title & rating difference
SELECT
    movie_title,
    critics_vs_audience_difference
FROM movies_stage;

-- Top 10 movies ( biggest rating difference ) ----------
SELECT
    movie_title,
    tomatometer_rating,
    audience_rating,
    critics_vs_audience_difference
FROM movies_stage
ORDER BY ABS(critics_vs_audience_difference) DESC
LIMIT 10;

--  Movies where audiences rated higher than critics
SELECT
    movie_title,
    tomatometer_rating,
    audience_rating,
    critics_vs_audience_difference
FROM movies_stage
WHERE critics_vs_audience_difference < 0
ORDER BY critics_vs_audience_difference;

--  Movies where critics rated higher than audiences
SELECT
    movie_title,
    tomatometer_rating,
    audience_rating,
    critics_vs_audience_difference
FROM movies_stage
WHERE critics_vs_audience_difference > 0
ORDER BY critics_vs_audience_difference DESC;

-- Categorize rating differences ****************************
SELECT
    CASE
        WHEN ABS(critics_vs_audience_difference) <= 10 THEN 'Small Difference'
        WHEN ABS(critics_vs_audience_difference) <= 25 THEN 'Moderate Difference'
        ELSE 'Large Difference'
    END AS difference_category,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY difference_category
ORDER BY total_movies DESC;

-- Decade movie release  *******************

-- movies by decade --
SELECT
    decade,
    COUNT(*) AS total_movies
FROM movies_stage
GROUP BY decade
ORDER BY decade; 

-- Average Tomatometer rating  --
SELECT
    decade,
    ROUND(AVG(tomatometer_rating), 2) AS avg_critics_rating
FROM movies_stage
GROUP BY decade
ORDER BY avg_critics_rating DESC;









-- ------------------------------------------------------------------------------- -- 
--                                          END                                  --
-- -------------------------------------------------------------------------------- --