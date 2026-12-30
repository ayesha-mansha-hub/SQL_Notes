-- 02 Table Queries
-- Topic: Create, Insert, Select, Update, Alter, Truncate, Delete

CREATE DATABASE IF NOT EXISTS instagram;
USE instagram;

--   1-> CREATing table
-- Syntax: CREATE TABLE table_name( 
-- col1_name datatype constraint,
-- col2_name datatype constraint);

/* Constraints:-
1. NOT NULL  -> value should not be null/empty
2. UNIQUE  -> each value of column should be different/unique
3. DEFAULT value  -> sets a default if not entered by user
4. CHECK  -> enters valu based on a condition
NOTE: we can write CHECK contraint with the column name or seperately at the end 
*/

CREATE TABLE user (
id INT, 
name VARCHAR(30) NOT NULL,
age INT,
email VARCHAR(30) UNIQUE,
followers INT DEFAULT 0,
followings INT DEFAULT 0,
CONSTRAINT age_check CHECK (age >= 18) -- checkname is optional but makes the CHECK reusable
);

ALTER TABLE user ADD PRIMARY KEY (id);

/* Two more Important Contraints
1. PRIMARY KEY  -> makes the column UNIQUE and NOT NULL
2. FOREIGN KEY  -> links the table with another table and is primary key in that table
*/

-- Creating a second table
CREATE TABLE posts (
post_id INT PRIMARY KEY,
post_type VARCHAR(15), 
user_id INT,
FOREIGN KEY (user_id) REFERENCES user(id)
);

--    2-> INSERTing into Table
-- Syntax: INSERT INTO table_name
-- (col1_name, col2_name)
-- VALUES
-- (col1_val1, col2_val1),
-- (col1_val2, col2_val2);
-- NOTE: Order matters, insert values in the same order after VALUES command as columns name are written 

INSERT INTO user
(id, name, age, email, followers, followings)
VALUES
(1, "Ayesha", 20, "ayesha@yahoo.in", 200000, 3),
(2, "Ali", 19, "ali@yahoo.in", 205000, 200),
(3, "Ahmed", 22, "ahmed@yahoo.in", 20000, 35),
(4, "sidra", 20, "sidra@yahoo.in", 500, 1);


INSERT INTO user
(id, name, age, email, followers, followings)
VALUES
(5, "Eman", 20, "eman@yahoo.in", 2000, 3),
(6, "Asad", 19, "asad@yahoo.in", 205000, 200),
(7, "Arham", 22, "arham@yahoo.in", 500, 35),
(8, "saad", 20, "saad@yahoo.in", 50000, 1);

--    3-> SELECT command (selects and shows data from database
-- Syntax: SELECT col1, col2 FROM table_name;
-- To show all data Syntax: SELECT * FROM table_name;

SELECT id, name FROM user;
SELECT * FROM user;
-- To select only distinct values from a certain column use DISTINCT keyword
SELECT DISTINCT age FROM user;

--    4-> UPDATE (to update existing rows
-- Syntax: UPDATE table_name
-- SET col1 = val1, col2 = val2
-- WHERE condition;

-- NOTE: we can't update directly we first have to "SET SQL_SAFE_UPDATES = 0" (means turn OFF default safety lock and then turn ON (1) again after update)
SET SQL_SAFE_UPDATES = 0;

UPDATE user
SET followers = 10000
WHERE age = 22;

SET SQL_SAFE_UPDATES = 1; -- set back to 1

--    5-> DELETE (to delete existing rows)
-- Syntax: DELETE FROM table_name
-- WHERE condition;
-- NOTE: again by default SQL's safe mode is ON
SET SQL_SAFE_UPDATES = 0;

DELETE FROM user
WHERE age = 22;
-- NOTE: if we don't use a condition with DELETE satement it will delete all rows of table. So, always use a condition with it.
SELECT * FROM user;

--    6-> ALTER (to change the schema)
-- schema is the structure of the database

-- Syntax: 1-> to add a new column
-- ALTER TABLE table_name 
-- ADD COLUMN column_name datatype constraint;

ALTER TABLE user
ADD COLUMN city VARCHAR(25) DEFAULT "Islamabad";

-- 2-> To drop a column
-- ALTER TABLE table_name
-- DROP COLUMN col_name;
ALTER TABLE user
DROP COLUMN city;

-- 3-> To rename a table
-- Syntax: ALTER TABLE table_name
-- RENAME TO new_table_name;
ALTER TABLE user
RENAME TO user_table;

-- 4-> To change column / rename
-- Syntax: ALTER TABLE table_name
-- CHANGE COLUMN old_name new_column_name new_datatype new_constraint;
ALTER TABLE user_table
CHANGE COLUMN followers subscribers INT DEFAULT 0; -- write same datatype and constraint if don't want to change

SELECT * FROM user_table;

-- 5-> To modify column (modify datatype/constraint, NOT rename column)
-- Syntax: ALTER TABLE table_user 
-- MODIFY col_name new_datatype new_constraint;

ALTER TABLE user_table
MODIFY subscribers INT DEFAULT 5;

--    7-> TRUNCATE (to delete tables data)
-- Syntax: TRUNCATE TABLE table_name;

-- first break the foreign key link
DROP TABLE posts;
TRUNCATE TABLE user_table;

-- NOTE: Difference between DROP TABLE and TRUNCATE TABLE is that DROP table deletes the table fully while TRUNCATE just deletes the data inside the table NOT the table



