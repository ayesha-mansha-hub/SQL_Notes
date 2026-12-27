-- 03 Clauses: WHERE, LIMIT, ORDER BY,  GROUP BY, HAVING
-- Clauses are used to select data based on some conditions

USE instagram;

--   1-> WHERE clause is used to define some conditions
-- Syntax: SELECT col1, col2 FROM table_name WHERE conditions;
SELECT *
FROM user
WHERE followers >= 20000;

-- Operators that can be used in WHERE clause:
-- 1. Arithmetic Operators: +(addition), -(addition), *(multiplication), /(division), %(modulus)
-- 2. Comparison Operators: = (equal to), !=(not equal to), >, < >=, <=
-- 3. Logical Operators: AND, OR, NOT, IN, BETWEEN, ALL, LIKE, ANY
-- 4. Bitwise Operators: & (bitwise AND), | (bitwsie OR)

-- => Logical Operators
-- IN -> within a list enclosed in (), BETWEEN -> between a given range
-- LIKE -> for pattern matching, ALL -> true if all values match,  ANY -> true if any one value match

SELECT * 
FROM user
WHERE age > 15 AND email IN ("ayesha@yahoo.in", "ameen@yahoo.in");

--    2-> LIMIT clause sets an upper limit on the number of rows (tuples) to be returned
-- Syntax: SELECT col1, col2 FROM table_name LIMIT number;

SELECT *
FROM user
LIMIT 2;  -- we can also write a condition before setting LIMT

--    3-> ORDER BY clause is used to sort in ascending (ASC) or descending order (DESC) 
-- Syntax: SELECT col1, col2 FROM table_name ORDER BY col_name(s) ASC/DESC; ASC-> ascending order, DESC-> descending order
SELECT *
FROM user
ORDER BY followers ASC; -- default order is Ascending

--    4-> GROUP BY clause
-- Groups rows that have the same values into summary rows. 
-- It collects data from multiple records and groups the result by one or more column.
-- Syntax: SELECT col1, col2 FROM table_name GROUP BY col_name(S);
-- generally we use group by with some aggregate functions

SELECT age, count(id)
FROM user
GROUP BY age;

-- NOTE: we can ONLY select those columns individually which have been used in GROUP BY
-- like in above query groups are made on basis of "age" column so we can also print that column but if we write any other col_name that will through ERROR

 --    5-> HAVING clause
 -- similar to WHERE clause i.e., applies some conditions in rows.
 -- But it is used when we want to apply any condition after grouping
 -- Syntax: SELECT col1, col2 FROM table_name 
 -- GROUP BY col_names
 -- HAVING condition;
 -- NOTE: WHERE is for table, HAVING is for a group. GROUPING is necessary for HAVING
 
 SELECT age, max(followers)
 FROM user
 GROUP BY age
 HAVING max(followers) > 500;


