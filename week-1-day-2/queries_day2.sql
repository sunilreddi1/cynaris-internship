
-- =====================================================
-- WEEK 1 - DAY 2: SQL JOINS
-- Database: SalesDB
-- Tables: day2_customers, day2_orders
-- =====================================================

USE SalesDB;


-- =====================================================
-- TABLE 1: CUSTOMERS
-- =====================================================

CREATE TABLE IF NOT EXISTS day2_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

-- Insert customer records only if the table is empty
INSERT INTO day2_customers
    (customer_id, customer_name, city)
SELECT new_data.customer_id,
       new_data.customer_name,
       new_data.city
FROM (
    SELECT 1 AS customer_id, 'Rahul' AS customer_name, 'Hyderabad' AS city
    UNION ALL
    SELECT 2, 'Priya', 'Bangalore'
    UNION ALL
    SELECT 3, 'Arjun', 'Chennai'
    UNION ALL
    SELECT 4, 'Sneha', 'Mumbai'
) AS new_data
WHERE NOT EXISTS (
    SELECT 1 FROM day2_customers
);

-- =====================================================
-- TABLE 2: ORDERS
-- =====================================================

CREATE TABLE IF NOT EXISTS day2_orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount DECIMAL(10,2)
);

-- Insert order records only if the table is empty
INSERT INTO day2_orders
    (order_id, customer_id, product, amount)
SELECT new_data.order_id,
       new_data.customer_id,
       new_data.product,
       new_data.amount
FROM (
    SELECT 101 AS order_id, 1 AS customer_id, 'Laptop' AS product, 55000.00 AS amount
    UNION ALL
    SELECT 102, 2, 'Mobile', 30000.00
    UNION ALL
    SELECT 103, 1, 'Keyboard', 5000.00
    UNION ALL
    SELECT 104, 5, 'Monitor', 15000.00
) AS new_data
WHERE NOT EXISTS (
    SELECT 1 FROM day2_orders
);


-- =====================================================
-- QUERY 1: INNER JOIN
-- Find customers who have placed orders
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
INNER JOIN day2_orders AS o
ON c.customer_id = o.customer_id;


-- =====================================================
-- QUERY 2: LEFT JOIN
-- Find all customers including those without orders
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
LEFT JOIN day2_orders AS o
ON c.customer_id = o.customer_id;


-- =====================================================
-- QUERY 3: RIGHT JOIN
-- Find all orders including unmatched customers
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
RIGHT JOIN day2_orders AS o
ON c.customer_id = o.customer_id;


-- =====================================================
-- QUERY 4: FULL OUTER JOIN
-- MySQL simulation using LEFT JOIN and UNION
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
LEFT JOIN day2_orders AS o
ON c.customer_id = o.customer_id

UNION

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.product,
    o.amount
FROM day2_customers AS c
RIGHT JOIN day2_orders AS o
ON c.customer_id = o.customer_id;


-- =====================================================
-- QUERY 5: FIND CUSTOMERS WITHOUT ORDERS
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name
FROM day2_customers AS c
LEFT JOIN day2_orders AS o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- =====================================================
-- QUERY 6: FIND ORDERS WITHOUT CUSTOMERS
-- =====================================================

SELECT
    o.order_id,
    o.product,
    o.amount
FROM day2_orders AS o
LEFT JOIN day2_customers AS c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- =====================================================
-- QUERY 7: JOIN WITH WHERE CONDITION
-- Find orders greater than 10000
-- =====================================================

SELECT
    c.customer_name,
    o.product,
    o.amount
FROM day2_customers AS c
INNER JOIN day2_orders AS o
ON c.customer_id = o.customer_id
WHERE o.amount > 10000;


-- =====================================================
-- QUERY 8: JOIN WITH GROUP BY
-- Calculate total sales for each customer
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.amount) AS total_sales
FROM day2_customers AS c
INNER JOIN day2_orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- =====================================================
-- QUERY 9: SELF JOIN
-- Find employees and their managers
-- =====================================================

CREATE TABLE IF NOT EXISTS day2_employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT
);

INSERT INTO day2_employees
    (employee_id, employee_name, manager_id)
SELECT new_data.employee_id,
       new_data.employee_name,
       new_data.manager_id
FROM (
    SELECT 1 AS employee_id, 'Rahul' AS employee_name, NULL AS manager_id
    UNION ALL
    SELECT 2, 'Priya', 1
    UNION ALL
    SELECT 3, 'Arjun', 1
    UNION ALL
    SELECT 4, 'Sneha', 2
) AS new_data
WHERE NOT EXISTS (
    SELECT 1 FROM day2_employees
);

SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM day2_employees AS e
LEFT JOIN day2_employees AS m
ON e.manager_id = m.employee_id;


-- =====================================================
-- QUERY 10: TABLE ALIASES
-- Retrieve customer and order details
-- =====================================================

SELECT
    cust.customer_name,
    ord.order_id,
    ord.product,
    ord.amount
FROM day2_customers AS cust
INNER JOIN day2_orders AS ord
ON cust.customer_id = ord.customer_id;


-- =====================================================
-- END OF DAY 2 SQL JOINS ASSIGNMENT
-- =====================================================
