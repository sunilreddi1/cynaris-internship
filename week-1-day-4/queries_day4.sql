
-- =====================================================
-- WEEK 1 - DAY 4: SQL SUBQUERIES & CTEs
-- Database: SalesDB
-- =====================================================

USE SalesDB;

-- STEP 1: CREATE TABLE

CREATE TABLE IF NOT EXISTS day4_sales (
    sale_id INT PRIMARY KEY,
    salesperson VARCHAR(50),
    region VARCHAR(50),
    amount DECIMAL(10,2)
);

-- STEP 2: INSERT SAMPLE DATA
-- Inserts records only if the table is empty.

INSERT INTO day4_sales (sale_id, salesperson, region, amount)
SELECT *
FROM (
    SELECT 1 AS sale_id, 'Rahul' AS salesperson, 'South' AS region, 50000.00 AS amount
    UNION ALL SELECT 2, 'Priya', 'South', 75000.00
    UNION ALL SELECT 3, 'Arjun', 'North', 40000.00
    UNION ALL SELECT 4, 'Sneha', 'North', 65000.00
    UNION ALL SELECT 5, 'Kiran', 'West', 30000.00
    UNION ALL SELECT 6, 'Meena', 'West', 55000.00
    UNION ALL SELECT 7, 'Rahul', 'South', 60000.00
    UNION ALL SELECT 8, 'Priya', 'South', 45000.00
    UNION ALL SELECT 9, 'Arjun', 'North', 80000.00
    UNION ALL SELECT 10, 'Kiran', 'West', 70000.00
) AS new_data
WHERE NOT EXISTS (
    SELECT 1 FROM day4_sales
);

-- VIEW DATA

SELECT * FROM day4_sales;


-- =====================================================
-- QUERY 1: NON-CORRELATED SUBQUERY
-- Find sales above average sales amount
-- =====================================================

SELECT *
FROM day4_sales
WHERE amount > (
    SELECT AVG(amount)
    FROM day4_sales
);


-- =====================================================
-- QUERY 2: CORRELATED SUBQUERY
-- Find the top salesperson in each region
-- =====================================================

SELECT
    s1.salesperson,
    s1.region,
    SUM(s1.amount) AS total_sales
FROM day4_sales s1
GROUP BY s1.salesperson, s1.region
HAVING SUM(s1.amount) >= ALL (
    SELECT SUM(s2.amount)
    FROM day4_sales s2
    WHERE s2.region = s1.region
    GROUP BY s2.salesperson
);


-- =====================================================
-- QUERY 3: REWRITE NESTED SUBQUERY USING CTE
-- Find sales above average using WITH
-- =====================================================

WITH average_sales AS (
    SELECT AVG(amount) AS avg_amount
    FROM day4_sales
)
SELECT *
FROM day4_sales
WHERE amount > (
    SELECT avg_amount
    FROM average_sales
);


-- =====================================================
-- QUERY 4: CHAIN TWO CTEs
-- Find regions with total sales above 100000
-- =====================================================

WITH regional_sales AS (
    SELECT
        region,
        SUM(amount) AS total_sales
    FROM day4_sales
    GROUP BY region
),
high_performing_regions AS (
    SELECT
        region,
        total_sales
    FROM regional_sales
    WHERE total_sales > 100000
)
SELECT *
FROM high_performing_regions;


-- =====================================================
-- END OF WEEK 1 - DAY 4
-- =====================================================
