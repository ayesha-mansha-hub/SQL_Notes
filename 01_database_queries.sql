-- 01 DATABASE Queries
-- Topic: Create, Use, View and Delete Databases in MySQL 

-- A database is like a container / folder where tables are stored
-- Snytax: CREATE DATABASE database_name;
-- A more safe command is: CREATE DATABASE IF NOT EXISTS database_name; -> means create db only if doesn't already exists

CREATE DATABASE IF NOT EXISTS college;
--  Run this and Refresh schemas 
-- You will see a new database named "college"

-- To see all Databases at any time:
SHOW DATABASES;

-- To work inside a database, first move inside that database using:
USE college;
-- After running USE the "college" db will be highlighted in Schemas

-- To see all tables in current database:
SHOW TABLES; -- empty for now because we have not created any table yet.

-- To Delete a database (NOTE: This can't be undone)
-- Syntax: DROP DATABASE db_name;
DROP DATABASE college;



