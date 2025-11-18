USE ecommerce_db;

-- 1) COUNT total customers
SELECT COUNT(*) AS total_customers 
FROM customers;

-- 2) AVG price of all products
SELECT AVG(price) AS average_price
FROM products;

-- 3) MIN & MAX price
SELECT MIN(price) AS minimum_price,
       MAX(price) AS maximum_price
FROM products;

-- 4) Total products in each category (GROUP BY)
SELECT category_id, COUNT(*) AS total_products
FROM products
GROUP BY category_id;



-- 5) HAVING – show only categories having more than 5 products
SELECT category_id, COUNT(*) AS total_products
FROM products
GROUP BY category_id
HAVING COUNT(*) > 5;

-- 6) Average price per category
SELECT category_id, AVG(price) AS avg_price
FROM products
GROUP BY category_id;

-- 7) Number of orders per customer
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;

-- 8) ROUND example – round average price
SELECT ROUND(AVG(price), 2) AS rounded_avg_price
FROM products;


show columns from payments;
show columns from addresses;

select count(distinct a.city) as
unique_cities
from addresses a;

select payment_method from payments;