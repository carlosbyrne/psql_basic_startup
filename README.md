How to initialise database & table from CLI:

```bash
createdb movies_directory
psql -h 127.0.0.1 movies_directory < movies_table.sql
psql -h 127.0.0.1 movies_directory
movies_directory=# SELECT * FROM movies;
```