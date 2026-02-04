DROP TABLE IF EXISTS movies;

CREATE TABLE movies (
  id SERIAL PRIMARY KEY,
  title VARCHAR(128),
  genre VARCHAR(128),
  release_year INT
);

INSERT INTO movies (title, genre, release_year)
VALUES ('The Godfather', 'Crime', 1972);

