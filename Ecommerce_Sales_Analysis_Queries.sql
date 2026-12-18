-- E-COMMERCE SALES ANALYSIS
-- MySQL queries for the fresher-level project
-- Database: ecommerce_sales_analysis
-- Sales formula: quantity * unit_price - discount_amount
-- These queries are read-only.

USE ecommerce_sales_analysis;

-- 1. BASIC DATA INSPECTION
SHOW TABLES;

SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_customer_records FROM customer;
SELECT COUNT(*) AS total_products FROM product;

SELECT * FROM orders LIMIT 10;
SELECT * FROM customer LIMIT 10;
SELECT * FROM product LIMIT 10;

-- 2. DATA QUALITY CHECKS
SELECT *
FROM orders
WHERE order_id IS NULL
   OR order_date IS NULL
   OR customer_id IS NULL
   OR product_id IS NULL
   OR quantity IS NULL
   OR unit_price IS NULL;

SELECT order_id, COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT o.customer_id
FROM orders AS o
LEFT JOIN customer AS c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT o.product_id
FROM orders AS o
LEFT JOIN product AS p ON o.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 3. KEY PERFORMANCE INDICATORS (KPIs)
SELECT ROUND(SUM(quantity * unit_price - discount_amount), 2) AS total_sales
FROM orders;

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;

SELECT COUNT(DISTINCT customer_id) AS unique_purchasing_customers
FROM orders;

SELECT COUNT(*) AS total_customer_records
FROM customer;

SELECT SUM(quantity) AS total_quantity_sold
FROM orders;

SELECT ROUND(
    SUM(quantity * unit_price - discount_amount) /
    COUNT(DISTINCT order_id), 2
) AS average_order_value
FROM orders;

SELECT ROUND(SUM(quantity * unit_price), 2) AS gross_sales
FROM orders;

SELECT ROUND(SUM(discount_amount), 2) AS total_discount
FROM orders;

-- 4. MONTHLY SALES TREND
SELECT MONTHNAME(order_date) AS month,
       ROUND(SUM(quantity * unit_price - discount_amount), 2) AS total_sales
FROM orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

-- 5. SALES BY PRODUCT CATEGORY
SELECT p.category,
       ROUND(SUM(o.quantity * o.unit_price - o.discount_amount), 2) AS total_sales
FROM orders AS o
JOIN product AS p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- 6. SALES BY REGION
SELECT c.region,
       ROUND(SUM(o.quantity * o.unit_price - o.discount_amount), 2) AS total_sales
FROM orders AS o
JOIN customer AS c ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_sales DESC;

-- 7. SALES BY CITY
SELECT c.city,
       ROUND(SUM(o.quantity * o.unit_price - o.discount_amount), 2) AS total_sales
FROM orders AS o
JOIN customer AS c ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_sales DESC;

-- 8. SALES BY PRODUCT
SELECT p.product_name,
       ROUND(SUM(o.quantity * o.unit_price - o.discount_amount), 2) AS total_sales
FROM orders AS o
JOIN product AS p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- 9. TOP 10 PRODUCTS BY SALES
SELECT p.product_name,
       ROUND(SUM(o.quantity * o.unit_price - o.discount_amount), 2) AS total_sales
FROM orders AS o
JOIN product AS p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 10. TOP 10 PRODUCTS BY QUANTITY SOLD
SELECT p.product_name,
       SUM(o.quantity) AS total_quantity
FROM orders AS o
JOIN product AS p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC
LIMIT 10;

-- 11. ORDERS BY PAYMENT METHOD
SELECT payment_method,
       COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- 12. ORDERS BY ORDER STATUS
SELECT order_status,
       COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 13. SALES BY CUSTOMER SEGMENT
SELECT c.customer_segment,
       ROUND(SUM(o.quantity * o.unit_price - o.discount_amount), 2) AS total_sales
FROM orders AS o
JOIN customer AS c ON o.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY total_sales DESC;

-- 14. TOP 10 CUSTOMERS BY SALES
SELECT c.customer_id,
       c.customer_name,
       ROUND(SUM(o.quantity * o.unit_price - o.discount_amount), 2) AS total_sales
FROM orders AS o
JOIN customer AS c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC
LIMIT 10;
