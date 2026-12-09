.read movies.sql
.read data.sql
-- Lab 11: SQL Aggregation
-- The lines above create the tables used in this lab (don't change them):
-- movies.sql has titles, principals, and names (Questions 1-3), and data.sql
-- has finals and sizes (Questions 4-5) and original and code (Questions 6-7).


-- Q1: Movie characters with "dog" in their name
CREATE TABLE dog_movies AS
  SELECT title, character
  FROM titles AS t JOIN principals AS p ON t.tconst = p.tconst 
  WHERE character LIKE "%dog%";


-- Q2: Actors who have been the lead in more than 10 movies
CREATE TABLE leads AS
  SELECT name, COUNT(*) AS lead_roles
  FROM principals AS p JOIN names AS n ON p.nconst = n.nconst
  WHERE p.ordering = 1
  GROUP BY n.nconst
  HAVING lead_roles > 10
  ORDER BY name, lead_roles DESC;


-- Q3: The number of movies over 3 hours long in each decade
CREATE TABLE long_movies AS
  SELECT ((year / 10 * 10) || "s") AS decade, COUNT(*) AS count
  FROM titles
  WHERE runtime > 180
  GROUP BY (year / 10);


-- Q4: The total number of seats for each course that uses at least two rooms
CREATE TABLE seats AS
  SELECT course, SUM(s.seats) AS total
  FROM finals AS f JOIN sizes AS s ON f.hall = s.room
  GROUP BY f.course
  HAVING COUNT(*) > 1;


-- Q5: The number of rooms each course shares with another course
CREATE TABLE shared AS
  SELECT a.course AS course, COUNT(DISTINCT b.hall) AS shared 
  FROM finals AS a JOIN finals AS b ON a.hall == b.hall
  WHERE a.course != b.course
  GROUP BY a.course;


-- Q6: The original message, decoded
CREATE TABLE decoded_once AS
  SELECT y 
  FROM code JOIN original ON x = word
  ORDER BY n ASC;


-- Q7: The original message, decoded twice
CREATE TABLE decoded_twice AS
  SELECT c.y AS y
  FROM decoded_once AS d JOIN code AS c ON c.x = d.y;
