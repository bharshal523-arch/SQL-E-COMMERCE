Show databases;

SHOW TABLES;

USE ecommerce_db;

-- Total Sales--

SELECT SUM(total_amount) AS TotalSales
FROM Orders;

-- Average Product Price--

SELECT AVG(price) AS AveragePrice
FROM Products;

-- Maximum Product Price--

SELECT MAX(price) AS HighestPrice
FROM Products;

-- Minimum Product Price--

SELECT MIN(price) AS LowestPrice
FROM Products;

-- Total Products-- 

SELECT COUNT(*) AS TotalProducts
FROM Products;

-- Average Rating-- 

SELECT AVG(rating) AS AverageRating
FROM Reviews;

