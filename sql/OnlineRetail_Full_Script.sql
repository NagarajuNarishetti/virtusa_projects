-- SQL Project: Online Retail Sales Analysis Database
-- Complete Script: Database, Tables, Data, and Queries

-- =========================
-- 1. CREATE DATABASE
-- =========================
CREATE DATABASE OnlineRetail;
USE OnlineRetail;

-- =========================
-- 2. CREATE TABLES
-- =========================

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    date DATE,
    FOREIGN KEY(customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY(order_id) REFERENCES Orders(order_id),
    FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

-- =========================
-- 3. INSERT DATA
-- =========================

-- Customers
INSERT INTO Customers VALUES
(1,'Rahul Sharma','Hyderabad'),
(2,'Priya Reddy','Bengaluru'),
(3,'Amit Verma','Delhi'),
(4,'Sneha Iyer','Chennai'),
(5,'Arjun Patel','Ahmedabad'),
(6,'Neha Singh','Mumbai'),
(7,'Karthik Nair','Kochi'),
(8,'Pooja Gupta','Pune'),
(9,'Vikram Joshi','Jaipur'),
(10,'Anjali Mehta','Surat'),
(11,'Rohit Kumar','Lucknow'),
(12,'Divya Rao','Visakhapatnam');

-- Products
INSERT INTO Products VALUES
(101,'Laptop','Electronics',60000),
(102,'Smartphone','Electronics',30000),
(103,'Headphones','Electronics',2500),
(104,'Office Chair','Furniture',7000),
(105,'Study Table','Furniture',12000),
(106,'Notebook','Stationery',120),
(107,'Pen Pack','Stationery',250),
(108,'Backpack','Accessories',1800),
(109,'Water Bottle','Accessories',600),
(110,'Monitor','Electronics',15000);

-- Orders
INSERT INTO Orders VALUES
(1001,1,'2025-01-10'),
(1002,2,'2025-01-15'),
(1003,3,'2025-02-05'),
(1004,4,'2025-02-18'),
(1005,5,'2025-03-08'),
(1006,1,'2025-03-20'),
(1007,6,'2025-04-02'),
(1008,7,'2025-04-15'),
(1009,2,'2025-05-06'),
(1010,8,'2025-05-20'),
(1011,9,'2025-06-10'),
(1012,10,'2025-06-18'),
(1013,5,'2025-07-05'),
(1014,3,'2025-07-15');

-- Note: Customers 11 (Rohit Kumar) and 12 (Divya Rao) have no orders,
-- so they will appear in the inactive customers query.

-- Order_Items
INSERT INTO Order_Items VALUES
(1001,101,1),
(1001,103,2),

(1002,102,1),
(1002,106,10),

(1003,101,1),
(1003,108,2),

(1004,104,1),
(1004,107,5),

(1005,102,2),
(1005,109,3),

(1006,110,1),
(1006,106,15),

(1007,101,1),
(1007,108,1),

(1008,105,1),
(1008,107,8),

(1009,102,1),
(1009,103,3),

(1010,104,2),
(1010,109,5),

(1011,110,2),
(1011,106,20),

(1012,101,1),
(1012,108,2),

(1013,102,1),
(1013,105,1),

(1014,103,4),
(1014,107,10);

-- =========================
-- 4. QUERIES
-- =========================

-- 4.1 Find Top-Selling Products
SELECT
    p.product_id,
    p.name,
    SUM(oi.quantity) AS total_quantity_sold
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_quantity_sold DESC;

-- 4.2 Identify Most Valuable Customers
SELECT
    c.customer_id,
    c.name,
    SUM(oi.quantity * p.price) AS total_spent
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Order_Items oi
ON o.order_id = oi.order_id
JOIN Products p
ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- 4.3 Monthly Revenue Calculation
SELECT
    MONTH(o.date) AS month,
    SUM(oi.quantity * p.price) AS revenue
FROM Orders o
JOIN Order_Items oi
ON o.order_id = oi.order_id
JOIN Products p
ON oi.product_id = p.product_id
GROUP BY MONTH(o.date)
ORDER BY month;

-- 4.4 Category-wise Sales Analysis
SELECT
    p.category,
    SUM(oi.quantity) AS total_items_sold,
    SUM(oi.quantity * p.price) AS total_sales
FROM Products p
JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- 4.5 Detect Inactive Customers
SELECT
    c.customer_id,
    c.name,
    c.city
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
