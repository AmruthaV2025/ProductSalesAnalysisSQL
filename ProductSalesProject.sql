-- 1. Create Database
CREATE DATABASE IF NOT EXISTS SimpleSalesDB;
USE SimpleSalesDB;

-- 2. Create Table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2)
);

-- 3. Insert Sample Data
INSERT INTO Sales VALUES
(1, 'Laptop', 1, 800.00),
(2, 'Smartphone', 2, 500.00),
(3, 'Notebook', 10, 5.00),
(4, 'Laptop', 1, 800.00);

-- 4. Queries

-- Total Revenue per Product
SELECT ProductName, SUM(Quantity * Price) AS TotalRevenue
FROM Sales
GROUP BY ProductName;

-- Total Revenue Overall
SELECT SUM(Quantity * Price) AS TotalRevenue
FROM Sales;