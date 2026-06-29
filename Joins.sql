Show databases;

USE ecommerce_db;

-- INNER JOINS --

-- Customer Orders--

SELECT
c.first_name,
c.last_name,
o.order_id,
o.total_amount,
o.status
FROM Customers c
INNER JOIN Orders o
ON c.customer_id=o.customer_id;

-- Product with Category--

SELECT
p.product_name,
c.category_name,
p.price
FROM Products p
INNER JOIN Categories c
ON p.category_id=c.category_id;

-- Product with Supplier--

SELECT
p.product_name,
s.supplier_name,
p.stock
FROM Products p
INNER JOIN Suppliers s
ON p.supplier_id=s.supplier_id;

-- Order Items with Product-- 

SELECT
oi.order_id,
p.product_name,
oi.quantity,
oi.price
FROM Order_Items oi
JOIN Products p
ON oi.product_id=p.product_id;

-- Multiple JOIN--

-- Complete Order Details--

SELECT
o.order_id,
c.first_name,
p.product_name,
oi.quantity,
o.total_amount
FROM Orders o
JOIN Customers c
ON o.customer_id=c.customer_id
JOIN Order_Items oi
ON o.order_id=oi.order_id
JOIN Products p
ON oi.product_id=p.product_id;

-- Shipment Details--

SELECT
c.first_name,
o.order_id,
s.courier_name,
s.delivery_status
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id
JOIN Shipment s
ON o.order_id=s.order_id;

-- Shipment details--

SELECT
c.first_name,
o.order_id,
s.courier_name,
s.delivery_status
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id
JOIN Shipment s
ON o.order_id=s.order_id;

-- Payment Details-- 

SELECT
c.first_name,
o.order_id,
p.payment_method,
p.payment_status
FROM Customers c
JOIN Orders o
ON c.customer_id=o.customer_id
JOIN Payments p
ON o.order_id=p.order_id;

-- left join--
-- Customers with Orders--

SELECT
c.first_name,
o.order_id
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id=o.customer_id;

-- Products with Reviews--

SELECT
p.product_name,
r.rating
FROM Products p
LEFT JOIN Reviews r
ON p.product_id=r.product_id;

-- Right joins--
-- Orders with Customers--

SELECT
c.first_name,
o.order_id
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id=o.customer_id;


