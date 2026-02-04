# Two Tables Design Recipe Template

_Copy this recipe template to design and create two related database tables from a specification._

## Extract nouns from the user stories or specification

```
As a coach
So I can get to know all students
I want to see a list of students' names.

As a coach
So I can get to know all students
I want to see a list of cohorts' names.

As a coach
So I can get to know all students
I want to see a list of cohorts' starting dates.

As a coach
So I can get to know all students
I want to see a list of students' cohorts.
```

```
Nouns:

student, name, cohort, start date,
```

## Infer the Table Name and Columns

Put the different nouns in this table. Replace the example with your own nouns.

| Record                | Properties          |
| --------------------- | ------------------  |
| students              | name, cohort
| cohorts               | name, start date

1. Name of the first table (always plural): `students` 

    Column names: `name`, `cohort`, 

2. Name of the second table (always plural): `cohorts` 

    Column names: `name`, `start_date`

## Decide the column types

[Here's a full documentation of PostgreSQL data types](https://www.postgresql.org/docs/current/datatype.html).

Most of the time, you'll need either `text`, `int`, `bigint`, `numeric`, or `boolean`. If you're in doubt, do some research or ask your peers.

Remember to **always** have the primary key `id` as a first column. Its type will always be `SERIAL`.

```
# EXAMPLE:

Table: students
id: SERIAL
name: VARCHAR
cohort: VARCHAR
cohort_id: INT

Table: cohorts
id: SERIAL
name: VARCHAR
start_date: DATE
```

## Write the SQL

```sql
-- EXAMPLE
-- file: student_directory.sql
-- Create the table without the foreign key first.
CREATE TABLE cohorts (
  id SERIAL PRIMARY KEY,
  name VARCHAR(128),
  start_date DATE
);

-- Then the table with the foreign key second.
CREATE TABLE students (
  id SERIAL PRIMARY KEY,
  name VARCHAR(128),
  cohort VARCHAR(128),
  cohort_id INT,
-- The foreign key name is always {other_table_singular}_id
  CONSTRAINT fk_cohort FOREIGN KEY (cohort_id)
  REFERENCES cohorts(id)
  ON DELETE CASCADE
);

```

## 6. Create the tables

```bash
psql -h 127.0.0.1 database_name < student_directory.sql
```