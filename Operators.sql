Show databases;

SHOW TABLES;

USE ecommerce_db;

-- Products with price greater than ₹5000 --
SELECT * 
FROM Products
WHERE price > 5000;

-- Products with stock less than 50--

SELECT *
FROM Products
WHERE stock < 50;

-- Orders between ₹1000 and ₹10000 --

SELECT *
FROM Orders
WHERE total_amount BETWEEN 1000 AND 10000;

-- Products not costing ₹999 --

SELECT *
FROM Products
WHERE price <> 999;

-- Products costing either ₹999 or ₹1499--

SELECT *
FROM Products
WHERE price = 999
OR price = 1499;

