
-- =====================================================
-- WEEK 1 - DAY 3: SQL AGGREGATIONS
-- Database: SalesDB
-- Topic: COUNT, SUM, AVG, MAX, MIN, GROUP BY, HAVING
-- =====================================================

-- STEP 1: SELECT DATABASE

USE SalesDB;


-- STEP 2: CREATE DAY 3 SALES TABLE

CREATE TABLE IF NOT EXISTS day3_sales (
    sale_id INT PRIMARY KEY,
    region VARCHAR(50),
    category VARCHAR(50),
    product_name VARCHAR(50),
    sale_date DATE,
    quantity INT,
    amount DECIMAL(10,2)
);


-- STEP 3: INSERT SAMPLE SALES RECORDS
-- Insert only if the table is empty

INSERT INTO day3_sales
    (sale_id, region, category, product_name,
     sale_date, quantity, amount)
SELECT
    new_data.sale_id,
    new_data.region,
    new_data.category,
    new_data.product_name,
    new_data.sale_date,
    new_data.quantity,
    new_data.amount
FROM (
    SELECT 1 AS sale_id, 'South' AS region,
           'Electronics' AS category, 'Laptop' AS product_name,
           '2026-01-05' AS sale_date, 2 AS quantity, 100000.00 AS amount
    UNION ALL
    SELECT 2, 'North', 'Furniture', 'Chair', '2026-01-10', 3, 15000.00
    UNION ALL
    SELECT 3, 'South', 'Electronics', 'Mobile', '2026-01-15', 4, 80000.00
    UNION ALL
    SELECT 4, 'West', 'Clothing', 'Shirt', '2026-02-05', 5, 10000.00
    UNION ALL
    SELECT 5, 'North', 'Electronics', 'Laptop', '2026-02-12', 1, 50000.00
    UNION ALL
    SELECT 6, 'South', 'Furniture', 'Table', '2026-02-18', 2, 30000.00
    UNION ALL
    SELECT 7, 'West', 'Electronics', 'Mobile', '2026-03-05', 3, 60000.00
    UNION ALL
    SELECT 8, 'North', 'Clothing', 'Jeans', '2026-03-12', 4, 12000.00
    UNION ALL
    SELECT 9, 'South', 'Electronics', 'Monitor', '2026-03-20', 2, 30000.00
    UNION ALL
    SELECT 10, 'West', 'Furniture', 'Chair', '2026-03-25', 3, 15000.00
) AS new_data
WHERE NOT EXISTS (
    SELECT 1 FROM day3_sales
);


-- STEP 4: VERIFY SAMPLE DATA

SELECT *
FROM day3_sales;


-- =====================================================
-- QUERY 1: COUNT()
-- Count total sales transactions
-- =====================================================

SELECT
    COUNT(*) AS total_orders
FROM day3_sales;


-- =====================================================
-- QUERY 2: SUM()
-- Calculate total sales revenue
-- =====================================================

SELECT
    SUM(amount) AS total_sales
FROM day3_sales;


-- =====================================================
-- QUERY 3: AVG()
-- Calculate average sales amount
-- =====================================================

SELECT
    AVG(amount) AS average_sales
FROM day3_sales;


-- =====================================================
-- QUERY 4: MAX() AND MIN()
-- Find highest and lowest sales
-- =====================================================

SELECT
    MAX(amount) AS highest_sales,
    MIN(amount) AS lowest_sales
FROM day3_sales;


-- =====================================================
-- QUERY 5: GROUP BY REGION
-- Calculate total sales for each region
-- =====================================================

SELECT
    region,
    SUM(amount) AS total_sales
FROM day3_sales
GROUP BY region
ORDER BY total_sales DESC;


-- =====================================================
-- QUERY 6: GROUP BY CATEGORY
-- Calculate total orders and sales by category
-- =====================================================

SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(amount) AS total_sales
FROM day3_sales
GROUP BY category
ORDER BY total_sales DESC;


-- =====================================================
-- QUERY 7: GROUP BY MONTH
-- Calculate monthly sales
-- =====================================================

SELECT
    DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
    SUM(amount) AS monthly_sales
FROM day3_sales
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY sales_month;


-- =====================================================
-- QUERY 8: HAVING
-- Find regions with sales greater than 80000
-- =====================================================

SELECT
    region,
    SUM(amount) AS total_sales
FROM day3_sales
GROUP BY region
HAVING SUM(amount) > 80000;


-- =====================================================
-- QUERY 9: WINDOW FUNCTION
-- Calculate regional sales totals using SUM OVER
-- =====================================================

SELECT
    sale_id,
    region,
    category,
    amount,
    SUM(amount) OVER (
        PARTITION BY region
    ) AS region_total_sales
FROM day3_sales
ORDER BY region, sale_id;


-- =====================================================
-- END OF WEEK 1 - DAY 3 SQL ASSIGNMENT
-- =====================================================
