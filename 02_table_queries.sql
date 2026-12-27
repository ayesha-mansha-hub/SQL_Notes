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




