-- Tables used in Questions 4-7 of Lab 11 (don't change this file)


-- The halls where each course holds its final, and the number of seats in each
-- room on campus (used in Questions 4-5)
CREATE TABLE finals (hall TEXT, course TEXT);

INSERT INTO finals VALUES
  ("RSF", "61A"),
  ("Wheeler", "61A"),
  ("Pimentel", "61A"),
  ("Li Ka Shing", "61A"),
  ("Stanley", "61A"),
  ("RSF", "61B"),
  ("Wheeler", "61B"),
  ("Morgan", "61B"),
  ("Wheeler", "61C"),
  ("Pimentel", "61C"),
  ("Soda 310", "61C"),
  ("Soda 306", "10"),
  ("RSF", "70");

CREATE TABLE sizes (room TEXT, seats INTEGER);

INSERT INTO sizes VALUES
  ("RSF", 900),
  ("Wheeler", 700),
  ("Pimentel", 500),
  ("Li Ka Shing", 300),
  ("Stanley", 300),
  ("Morgan", 100),
  ("Soda 306", 80),
  ("Soda 310", 40),
  ("Soda 320", 30);


-- A message and a substitution cipher for decoding it (used in Questions 6-7)
CREATE TABLE original AS
  SELECT 1 AS n, "It's" AS word UNION
  SELECT 2     , "The"          UNION
  SELECT 3     , "End";

CREATE TABLE code AS
  SELECT "Up" AS x, "Down" AS y UNION
  SELECT "Now"    , "Home"      UNION
  SELECT "It's"   , "What"      UNION
  SELECT "See"    , "Do"        UNION
  SELECT "Can"    , "See"       UNION
  SELECT "End"    , "Now"       UNION
  SELECT "What"   , "You"       UNION
  SELECT "The"    , "Happens"   UNION
  SELECT "Love"   , "Scheme"    UNION
  SELECT "Not"    , "Mess"      UNION
  SELECT "Happens", "Go";
