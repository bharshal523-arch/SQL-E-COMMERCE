-- Categories with more than 3 Products--

SELECT
category_id,
COUNT(*) AS TotalProducts
FROM Products
GROUP BY category_id
HAVING COUNT(*)>3;

-- Customers spending above ₹5000--

SELECT
customer_id,
SUM(total_amount) AS TotalSpent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount)>5000;

