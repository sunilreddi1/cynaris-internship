
-- ==========================================
-- WEEK 1 - DAY 1: SQL FUNDAMENTALS
-- Database: SalesDB
-- Table: sales
-- ==========================================

USE SalesDB;


-- Query 1: Retrieve all sales records
SELECT *
FROM sales;


-- Query 2: Filter sales above 15000
-- Comparison operator: Greater than (>)
SELECT *
FROM sales
WHERE amount > 15000;


-- Query 3: Use AND operator
-- Find Hyderabad sales above 10000
SELECT *
FROM sales
WHERE city = 'Hyderabad'
AND amount > 10000;


-- Query 4: Use OR operator
-- Find sales from Hyderabad or Bangalore
SELECT *
FROM sales
WHERE city = 'Hyderabad'
OR city = 'Bangalore';


-- Query 5: Use NOT operator
-- Find sales where payment status is not Paid
SELECT *
FROM sales
WHERE NOT payment_status = 'Paid';


-- Query 6: Use LIKE operator
-- Find customers whose names start with R
SELECT *
FROM sales
WHERE customer_name LIKE 'R%';


-- Query 7: Use IN operator
-- Find sales from selected cities
SELECT *
FROM sales
WHERE city IN ('Hyderabad', 'Bangalore', 'Chennai');


-- Query 8: Use BETWEEN operator
-- Find sales amounts between 5000 and 20000
SELECT *
FROM sales
WHERE amount BETWEEN 5000 AND 20000;


-- Query 9: Use IS NULL operator
-- Find records where city is missing
SELECT *
FROM sales
WHERE city IS NULL;


-- Query 10: Combine multiple conditions
-- Find Electronics sales above 10000
-- Only from Hyderabad or Bangalore
SELECT
    customer_name,
    product_name,
    category,
    amount,
    city
FROM sales
WHERE category = 'Electronics'
AND amount > 10000
AND city IN ('Hyderabad', 'Bangalore');


-- ==========================================
-- END OF DAY 1 SQL PRACTICAL
-- ==========================================
