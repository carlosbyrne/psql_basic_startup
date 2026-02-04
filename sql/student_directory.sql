
DROP TABLE IF EXISTS cohorts CASCADE;
CREATE TABLE cohorts (
  id SERIAL PRIMARY KEY,
  name VARCHAR(128),
  start_date DATE
);

DROP TABLE IF EXISTS students;
CREATE TABLE students (
  id SERIAL PRIMARY KEY,
  name VARCHAR(128),
  cohort VARCHAR(128),
  cohort_id INT,
  CONSTRAINT fk_cohort FOREIGN KEY (cohort_id)
  REFERENCES cohorts(id)
  ON DELETE CASCADE
);

INSERT INTO cohorts (name, start_date) 
VALUES ('Data Engineering', '2022-10-03'),
       ('Software Development', '2025-08-01');

INSERT INTO students (name, cohort, cohort_id)
VALUES ('Carlos B', 'Software Development', 2);

SELECT * FROM cohorts;
SELECT * FROM students;

