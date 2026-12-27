-- 04 Aggregate Functions
-- Aggregate functions perform a calculation on a set o values, and return a single value
-- COUNT(), MAX(), MIN(), SUM(), AVG()
-- Example: SELECT max(col_name) FROM table_name;

USE instagram;

SELECT max(followers)
FROM user;

SELECT count(age)
FROM user
WHERE age > 20;

