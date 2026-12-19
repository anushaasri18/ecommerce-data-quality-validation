
-- PROJECT 2: E-COMMERCE DATA QUALITY VALIDATION
-- Database: SQLite
-- Table: ecommerce_orders

-- QUERY 1: Find duplicate Order IDs
SELECT OrderID, COUNT(*) AS occurrence_count
FROM ecommerce_orders
GROUP BY OrderID
HAVING COUNT(*) > 1;

-- QUERY 2: Find missing Customer IDs
SELECT *
FROM ecommerce_orders
WHERE CustomerID IS NULL
   OR TRIM(CustomerID) = '';

-- QUERY 3: Find invalid Unit Prices
SELECT *
FROM ecommerce_orders
WHERE UnitPrice <= 0;

-- QUERY 4: Find invalid Order Dates
-- Uses the corrected date validation logic.
SELECT *
FROM ecommerce_orders
WHERE OrderDate IS NULL
   OR TRIM(OrderDate) = ''
   OR (
       LENGTH(OrderDate)
       - LENGTH(REPLACE(OrderDate, '/', ''))
   ) != 2
   OR DATE(
       printf(
           '%04d-%02d-%02d',
           CAST(SUBSTR(OrderDate, -4) AS INTEGER),
           CAST(SUBSTR(OrderDate, 1, INSTR(OrderDate, '/') - 1) AS INTEGER),
           CAST(SUBSTR(
               SUBSTR(OrderDate, INSTR(OrderDate, '/') + 1),
               1,
               INSTR(SUBSTR(OrderDate, INSTR(OrderDate, '/') + 1), '/') - 1
           ) AS INTEGER)
       )
   ) IS NULL;
