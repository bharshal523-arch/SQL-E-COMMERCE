Show databases;

SHOW TABLES;

USE ecommerce_db;

-- Customers from Mumbai --

SELECT *
FROM Addresses
WHERE city = 'Mumbai';

-- Delivered Orders--

SELECT *
FROM Orders
WHERE status='Delivered';

-- Products containing Laptop--

SELECT *
FROM Products
WHERE product_name LIKE '%Laptop%';

-- Reviews with Rating 5 --

SELECT *
FROM Reviews
WHERE rating=5;

-- Payment by UPI--

SELECT *
FROM Payments
WHERE payment_method='UPI';

-- Sorting--

-- Products by Price (Highest First)--

SELECT *
FROM Products
ORDER BY price DESC;

-- Products by Stock--

SELECT *
FROM Products
ORDER BY stock ASC;

-- Orders by Date--

SELECT *
FROM Orders
ORDER BY order_date DESC;

-- Customers by First Name--

SELECT *
FROM Customers
ORDER BY first_name;

-- Reviews by Rating--

SELECT *
FROM Reviews
ORDER BY rating DESC;

