-- Customers table
CREATE TABLE customers (customer_id VARCHAR(100),
customer_unique_id VARCHAR(100),
customer_zip_code_prefix VARCHAR(100),
customer_city VARCHAR(100),
customer_state VARCHAR(100));

-- geolocation table
CREATE TABLE geolocation (geolocation_zip_code_prefix VARCHAR(100),
geolocation_lat VARCHAR(100),
geolocation_lng VARCHAR(100),
geolocation_city VARCHAR(100),
geolocation_state VARCHAR(100));

-- order items table
CREATE TABLE order_items (order_id VARCHAR(100),
order_item_id VARCHAR(100),
product_id VARCHAR(100),
seller_id VARCHAR(100),
shipping_limit_date VARCHAR(100),
price VARCHAR(100),
freight_value VARCHAR(100));


-- order payments table
CREATE TABLE order_payments (order_id VARCHAR(100),
payment_sequential VARCHAR(100),
payment_type VARCHAR(100),
payment_installments VARCHAR(100),
payment_value VARCHAR(100));


-- order reviews table
CREATE TABLE order_reviews (review_id VARCHAR(100),
order_id VARCHAR(100),
review_score VARCHAR(100),
review_comment_title VARCHAR(100),
review_comment_message TEXT,
review_creation_date VARCHAR(100),
review_answer_timestamp VARCHAR(100));


-- orders table
CREATE TABLE orders (order_id VARCHAR(100),
customer_id VARCHAR(100),
order_status VARCHAR(100),
order_purchase_timestamp VARCHAR(100),
order_approved_at VARCHAR(100),
order_delivered_carrier_date VARCHAR(100),
order_delivered_customer_date VARCHAR(100),
order_estimated_delivery_date VARCHAR(100));


-- products table
CREATE TABLE products (product_id VARCHAR(100),
product_category_name VARCHAR(100),
product_name_lenght VARCHAR(100),
product_description_lenght VARCHAR(100),
product_photos_qty VARCHAR(100),
product_weight_g VARCHAR(100),
product_length_cm VARCHAR(100),
product_height_cm VARCHAR(100),
product_width_cm VARCHAR(100));



-- sellers table
CREATE TABLE sellers (seller_id VARCHAR(100),
seller_zip_code_prefix VARCHAR(100),
seller_city VARCHAR(100),
seller_state VARCHAR(100));


-- order_product category table
CREATE TABLE product_category (product_category_name VARCHAR(100),
product_category_name_english VARCHAR(100));



SET GLOBAL local_infile = 1;


-- Load customers table
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM customers;







-- Load geolocation table
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_geolocation_dataset.csv'
INTO TABLE geolocation
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT * FROM geolocation;



-- Load order items dataset
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_order_items_dataset.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM order_items;




-- Load order payments dataset
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_order_payments_dataset.csv'
IGNORE INTO TABLE order_payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT * FROM order_payments;


-- Load order review dataaset
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_order_reviews_dataset.csv'
IGNORE INTO TABLE order_reviews
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT * FROM order_reviews;



-- Load orders table
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SELECT * FROM orders;




-- Load products dataset
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM products;




-- Load sellers dataset
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/olist_sellers_dataset.csv'
INTO TABLE sellers
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;





-- Load product category translation table
LOAD DATA LOCAL INFILE 'C:/Users/JIBOLA/Downloads/olist datasets/product_category_name_translation.csv'
INTO TABLE product_category
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM product_category;






-- Table Casting

-- Casting Order items Table
CREATE TABLE order_items_cast AS
SELECT order_id, order_item_id, product_id, seller_id,
STR_TO_DATE(NULLIF(shipping_limit_date,''), '%m/%d/%Y %H:%i') AS shipping_limit_date,
CAST(price AS DECIMAL(10,2)) AS price,
CAST(freight_value AS DECIMAL(10,2)) AS freight_value
FROM order_items;

SELECT * FROM order_items_cast;



-- Casting order payments table
CREATE TABLE order_payments_cast AS
SELECT order_id, 
CAST(payment_sequential AS SIGNED) AS payment_sequential, payment_type,
CAST(payment_installments AS SIGNED) AS payment_installments,
CAST(payment_value AS DECIMAL(10,2)) AS payment_value
FROM order_payments;


SELECT * FROM order_payments_cast;




-- Casting order reviews table
CREATE TABLE order_reviews_cast AS
SELECT review_id, order_id,
CAST(review_score AS SIGNED) AS review_score,
review_comment_title,
review_comment_message,
STR_TO_DATE(review_creation_date, '%m/%d/%Y %H:%i') AS review_creation_date,
STR_TO_DATE(review_answer_timestamp, '%m/%d/%Y %H:%i') AS review_answer_timestamp
FROM order_reviews;


SELECT * FROM order_reviews_cast;





-- Cast Orders Table


-- This query didnt work
CREATE TABLE orders_cast AS
SELECT order_id, customer_id, order_status,
STR_TO_DATE(NULLIF(order_purchase_timestamp), '%m/%d/%Y %H:%i') AS order_purchase_timestamp,
STR_TO_DATE(NULLIF(order_approved_at), '%m/%d/%Y %H:%i') AS order_approved_at,
STR_TO_DATE(NULLIF(order_delivered_carrier_date), '%m/%d/%Y %H:%i') AS order_delivered_carrier_date,
STR_TO_DATE(NULLIF(order_delivered_customer_date), '%m/%d/%Y %H:%i') AS order_delivered_customer_date,
STR_TO_DATE(NULLIF(order_estimated_delivery_date), '%m/%d/%Y %H:%i') AS order_estimated_delivery_date
FROM orders;



-- Diagnostic check
SELECT order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date,
length(order_estimated_delivery_date) FROM orders
LIMIT 5;




-- Correct orders casting
SET SQL_SAFE_UPDATES = 0;
 

UPDATE orders
SET
order_purchase_timestamp = STR_TO_DATE(NULLIF(TRIM(REPLACE(order_purchase_timestamp, '\r', '')),''), '%m/%d/%Y %H:%i'),
order_approved_at = STR_TO_DATE(NULLIF(TRIM(REPLACE(order_approved_at, '\r', '')),''), '%m/%d/%Y %H:%i'),
order_delivered_carrier_date = STR_TO_DATE(NULLIF(TRIM(REPLACE(order_delivered_carrier_date, '\r', '')),''), '%m/%d/%Y %H:%i'),
order_delivered_customer_date = STR_TO_DATE(NULLIF(TRIM(REPLACE(order_delivered_customer_date, '\r', '')),''), '%m/%d/%Y %H:%i'),
order_estimated_delivery_date = STR_TO_DATE(NULLIF(TRIM(REPLACE(order_estimated_delivery_date, '\r', '')),''), '%m/%d/%Y %H:%i');


SELECT * FROM orders;



ALTER TABLE orders
MODIFY COLUMN order_purchase_timestamp DATETIME,
MODIFY COLUMN order_approved_at DATETIME,
MODIFY COLUMN order_delivered_carrier_date DATETIME,
MODIFY COLUMN order_delivered_customer_date DATETIME,
MODIFY COLUMN order_estimated_delivery_date DATETIME;


SET SQL_SAFE_UPDATES = 1;

SELECT * FROM orders;



-- Casting Products Table

CREATE TABLE products_cast AS
SELECT product_id, 
NULLIF(TRIM(product_category_name), '') AS product_category_name,
CAST(NULLIF(TRIM(product_name_lenght), '') AS SIGNED) AS product_name_lenght,
CAST(NULLIF(TRIM(product_description_lenght), '') AS SIGNED) AS product_description_lenght,
CAST(NULLIF(TRIM(product_photos_qty), '') AS SIGNED) AS product_photos_qty,
CAST(NULLIF(TRIM(product_weight_g), '') AS SIGNED) AS product_weight_g,
CAST(NULLIF(TRIM(product_length_cm), '') AS SIGNED) AS product_length_cm,
CAST(NULLIF(TRIM(product_height_cm), '') AS SIGNED) AS product_height_cm,
CAST(NULLIF(TRIM(REPLACE(product_width_cm, '\r', '')), '') AS SIGNED) AS product_width_cm
FROM products;



SELECT * FROM products_cast;









-- Table checks table
-- 1. Customers Table
SELECT * FROM customers;

-- 2. Geolocation table
SELECT * FROM geolocation;

-- 3. Order items table
DROP TABLE order_items;
SELECT * FROM order_items_cast;
RENAME TABLE order_items_cast TO order_items;
SELECT * FROM order_items;


-- 4. Order payments table
DROP TABLE order_payments;
SELECT * FROM order_payments;
RENAME TABLE order_payments_cast TO order_payments;

-- 5. Order reviews table
DROP TABLE order_reviews;
SELECT * FROM order_reviews_cast;
RENAME TABLE order_reviews_cast TO order_reviews;
SELECT * FROM order_reviews;

SELECT * FROM order_reviews;

-- 6. Orders table
SELECT * FROM orders;

-- 7. Products table
DROP TABLE products;
SELECT * FROM products_cast;
RENAME TABLE products_cast TO products;
SELECT * FROM products;

-- 8. Products category translation table
SELECT * FROM product_category;

-- 9. Sellers Table
SELECT * FROM sellers;





-- Creating master table

-- Order base table
CREATE OR REPLACE VIEW 	order_base AS
WITH 
items AS(
SELECT order_id, SUM(price) AS product_value,
SUM(freight_value) AS shipping_charge
FROM order_items
GROUP BY 1),

reviews AS(
SELECT order_id, review_score, ROW_NUMBER() OVER(PARTITION BY order_id
ORDER BY review_answer_timestamp DESC, review_creation_date DESC, review_id DESC, review_score DESC) AS rn
FROM order_reviews
WHERE review_score BETWEEN 1 AND 5)

SELECT orders.order_id, orders.order_status, DATE(orders.order_purchase_timestamp) AS purchase_date,
customers.customer_state, customers.customer_city,
items.product_value, items.shipping_charge,
DATEDIFF(orders.order_delivered_customer_date, orders.order_purchase_timestamp) AS delivery_days,
DATEDIFF(orders.order_delivered_customer_date, orders.order_estimated_delivery_date) AS delay_days,
100.0 * (items.shipping_charge/NULLIF(items.product_value,0)) AS shipping_burden_pct,
reviews.review_score

FROM orders
LEFT JOIN items ON orders.order_id = items.order_id
LEFT JOIN reviews ON orders.order_id = reviews.order_id AND reviews.rn = 1
LEFT JOIN customers ON orders.customer_id = customers.customer_id;


SELECT * FROM order_base;



-- Order analysis table

CREATE OR REPLACE VIEW order_analysis AS
SELECT *,
CASE	
WHEN delay_days >0 THEN 'Late'
ELSE 'On Time'
END AS delivery_status,

CASE
WHEN review_score <=2 THEN 1
ELSE 0
END AS low_review,

CASE
WHEN product_value <=50 THEN '1: <=50'
WHEN product_value <=100 THEN '2: >50-100'
WHEN product_value <=200 THEN '3: >100-200'
WHEN product_value <=500 THEN '4: >200-500'
ELSE '5: >500'
END AS price_band,

CASE
WHEN shipping_burden_pct <=10 THEN '1: 0-10%'
WHEN shipping_burden_pct <=20 THEN '2: >10-20%'
WHEN shipping_burden_pct <=30 THEN '3: >20-30%'
WHEN shipping_burden_pct <=50 THEN '4: >30-50%'
WHEN shipping_burden_pct <=100 THEN '5: >50-100%'
ELSE '6: >100%'
END AS shipping_band

FROM order_base
WHERE order_status = 'Delivered'
AND delivery_days >=0
AND delay_days IS NOT NULL
AND review_score BETWEEN 1 AND 5
AND product_value >0
AND shipping_charge >=0;


SELECT * FROM order_analysis;




-- Answering questions from the brief

-- 1 How many orders were placed? How many orders are in each order_status?
SELECT COUNT(order_id) FROM order_base;

SELECT order_status, COUNT(*) AS total_orders FROM order_base
GROUP BY order_status
ORDER BY 2 DESC;

-- How many order status do we have
SELECT COUNT(DISTINCT order_status) FROM order_base;



-- 2. What is the total product value, total shipping charge and average product value per order?
SELECT SUM(product_value) AS total_product_value, SUM(shipping_charge) AS total_shipping_cost, ROUND(AVG(product_value), 2) AS avg_product_value, ROUND(SUM(product_value + shipping_charge), 2) AS total_order_value FROM order_base;


 
 SELECT * FROM order_analysis;
  
-- 3. What is the average review_score? What percentage of orders received a score of 1 or 2?
SELECT COUNT(*) AS total_order_base, ROUND(AVG(review_score), 2) AS avg_review, SUM(low_review) AS low_review, ROUND((100 * AVG(low_review)), 2) AS low_review_pct
FROM order_analysis;


-- 4. How long does delivery take on average? What percentage is On Time and what percentage is Late?
SELECT CONCAT_WS(' ', ROUND(AVG(delivery_days), 2), 'days') AS avg_delivery_days FROM order_analysis;


SELECT delivery_status, COUNT(*) AS total_deliverys, ROUND((COUNT(*) / SUM(COUNT(*)) OVER() * 100), 2) AS status_pct FROM order_analysis
GROUP BY 1;



-- 5. For each customer_state, how many orders are there, what is the late rate, average shipping burden and average review score?
SELECT customer_state, COUNT(order_id) AS total_orders, 
ROUND(100 * SUM(CASE WHEN delivery_status = 'Late' THEN 1 ELSE 0
END) / COUNT(*), 2) AS late_rate,
ROUND(AVG(shipping_burden_pct), 2) AS avg_shipping_burden, ROUND(AVG(review_score), 2) AS avg_review_score
FROM order_analysis
GROUP BY 1
ORDER BY 2 DESC;




-- 6. For each price_band, how many orders are there, and what are the average product value, shipping charge and shipping burden?
SELECT price_band, COUNT(order_id) AS total_orders, ROUND(AVG(product_value), 2) AS avg_product_value, 
ROUND(AVG(shipping_charge), 2) avg_shipping_charge, ROUND(AVG(shipping_burden_pct), 2) AS avg_burden_pct 
FROM order_analysis
GROUP BY 1
ORDER BY 1;


-- 7. How many orders have shipping charges above 30%, above 50% and above 100% of product value? What percentage of the sample is each?
SELECT shipping_band, COUNT(order_id) AS total_orders, ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2) AS order_pct FROM order_analysis
WHERE shipping_band IN ('4: >30-50%', '5: >50-100%', '6: >100%')
GROUP BY 1;



SELECT 
CASE WHEN shipping_burden_pct >30 THEN '>30%'
WHEN shipping_burden_pct >50 THEN '>50%'
WHEN shipping_burden_pct >100 THEN '100%'
END AS shipping_group, COUNT(order_id) AS total_orders, ROUND((COUNT(*) / SUM(COUNT(*)) OVER()) * 100, 2) AS order_pct
FROM order_analysis
WHERE shipping_burden_pct > 30
GROUP BY 1;



-- 8. Which customer_state has the highest average shipping burden? How many orders in each state have burden above 30%?
WITH b AS(
SELECT customer_state, COUNT(shipping_burden_pct) AS orders_above_30_pct_burden FROM order_analysis
WHERE shipping_burden_pct > 30
GROUP BY 1)

SELECT order_analysis.customer_state, ROUND(AVG(order_analysis.shipping_burden_pct), 2) AS avg_shipping_burden_pct, b.orders_above_30_pct_burden 
FROM order_analysis
JOIN b
ON order_analysis.customer_state = b.customer_state
GROUP BY 1
ORDER BY 2 DESC;


-- 9. Across shipping_band groups, what are the average review scores and percentages of low reviews?
SELECT shipping_band, COUNT(order_id) AS total_orders, ROUND(AVG(review_score), 2) AS avg_review_score, ROUND((100 * AVG(low_review)), 2) AS low_review_pct 
FROM order_analysis
GROUP BY 1
ORDER BY 2 DESC;




-- 10. For On Time orders only, does average review_score change across shipping_band groups?
SELECT shipping_band, ROUND(AVG(review_score), 2) AS avg_review_score FROM order_analysis
WHERE delivery_status = 'On Time'
GROUP BY 1
ORDER BY 2 DESC;


SELECT * FROM order_analysis;

-- 11. For On Time orders in the same price_band, do different shipping_band groups have different review scores?
SELECT price_band, shipping_band, COUNT(order_id) AS total_orders, ROUND(AVG(review_score), 2) AS avg_review_score, ROUND(100 * AVG(low_review), 2) AS low_review_pct FROM order_analysis
WHERE delivery_status = 'On Time'
GROUP BY 1, 2
ORDER BY 1, 3 DESC;


-- 12. If Olist paid 20% of shipping charges for orders worth R$50 or less with shipping burden above 30%, how many orders would qualify and how much would the subsidy cost on those historical orders?
SELECT COUNT(*) AS total_orders, ROUND(SUM(20/100 * shipping_charge), 2) AS subsidy FROM order_analysis
WHERE product_value BETWEEN 0 AND 50
AND shipping_burden_pct >30;


-- 13. Compare four groups: On Time / Late and shipping burden <=30% / >30%. Which group has the lowest average review score and highest low-review percentage?
SELECT delivery_status, 
CASE WHEN shipping_burden_pct > 30 THEN '>30'
ELSE '<=30'
END AS shipping_group, 
COUNT(*) AS total_orders, ROUND(AVG(review_score), 2) AS avg_review, ROUND(100 * AVG(low_review), 2) AS low_review_pct
FROM order_analysis
GROUP BY 1, 2;






-- Not in the brief
-- Are customers who are paying high shipping fee happy
SELECT shipping_band, COUNT(order_id), AVG(review_score) FROM order_analysis
WHERE delivery_status = 'On Time'
GROUP BY 1;

SELECT shipping_band, COUNT(order_id), AVG(review_score) FROM order_analysis
WHERE delivery_status = 'Late'
GROUP BY 1;


SET SQL_SAFE_UPDATES = 0;

UPDATE customers
SET
customer_state = TRIM(REPLACE(customer_state, '/r', ''));

SET SQL_SAFE_UPDATES = 1;