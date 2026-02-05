-- ==========================================================
-- PROJECT: B2B Retail Customer Analytics Report (H1 2004)
-- DESCRIPTION: Sales Performance & Customer Acquisition Growth
-- DATABASE: MySQL (Educational Dataset via DQLab)
-- ==========================================================

-- ----------------------------------------------------------
-- 1. Sales Growth & Performance Analysis
-- ----------------------------------------------------------

-- A. Total Sales and Revenue on Quarter-1 and Quarter-2
-- Objective: Calculate total units sold and gross revenue for shipped orders.
SELECT 
    SUM(quantity) as total_penjualan,
    SUM(quantity * priceeach) as revenue
FROM orders_1
WHERE status = 'Shipped';

SELECT 
    SUM(quantity) as total_penjualan,
    SUM(quantity * priceeach) as revenue
FROM orders_2
WHERE status = 'Shipped';

-- B. Overall Sales Performance Comparison
-- Objective: Combine Q1 & Q2 data to calculate performance by quarter.
SELECT
    quarter,
    SUM(quantity) as total_penjualan,
    SUM(quantity * priceeach) as revenue
FROM
    (SELECT orderNumber, status, quantity, priceEach, '1' as quarter FROM orders_1
     UNION
     SELECT orderNumber, status, quantity, priceEach, '2' as quarter FROM orders_2
    ) as tabel_a
WHERE status = 'Shipped'
GROUP BY 1;


-- ----------------------------------------------------------
-- 2. Customer Analytics
-- ----------------------------------------------------------

-- A. Customer Acquisition Growth
-- Objective: Compare unique customer registrations between Q1 and Q2 2004.
SELECT
    quarter,
    COUNT(DISTINCT customerID) as total_customers
FROM (
    SELECT customerID, createDate, QUARTER(createDate) as quarter
    FROM customer
    WHERE createDate >= '2004-01-01' AND createDate <= '2004-06-30'
) as tabel_b
GROUP BY quarter;

-- B. Customer Transaction Conversion Rate
-- Objective: Identify registered customers who successfully placed an order.
SELECT
    quarter,
    COUNT(customerID) as total_customers
FROM (
    SELECT customerID, QUARTER(createDate) as quarter
    FROM customer
    WHERE createDate >= '2004-01-01' AND createDate <= '2004-06-30'
    AND customerID IN (
        SELECT DISTINCT customerID FROM orders_1
        UNION
        SELECT DISTINCT customerID FROM orders_2
    )
) AS tabel_b
GROUP BY quarter;

-- C. Top Product Categories in Quarter-2
-- Objective: Identify product categories with the highest order volume in Q2.
SELECT *
FROM (
    SELECT
        LEFT(productCode, 3) AS categoryID,
        COUNT(DISTINCT orderNumber) AS total_order,
        SUM(quantity) AS total_penjualan
    FROM orders_2
    WHERE status = 'Shipped'
    GROUP BY 1
) t
ORDER BY total_order DESC;

-- D. Customer Retention Analysis (Cohort Q1 to Q2)
-- Objective: Calculate the percentage of Q1 customers returning in Q2.
-- NOTE: Total unique customers in Q1 is 25.
SELECT 
    '1' as quarter,
    (COUNT(DISTINCT customerID) * 100 / 25) as Q2
FROM orders_1
WHERE customerID IN (
    SELECT DISTINCT customerID FROM orders_2
);
