SELECT VERSION();
CREATE DATABASE SalesDB;
USE SalesDB;
SHOW DATABASES;
USE salesdb;
SHOW TABLES;
CREATE TABLE Sales (
    OrderID INT,
    OrderDate DATE,
    Customer VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Category VARCHAR(50),
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    Discount DECIMAL(10,2),
    Sales DECIMAL(12,2),
    Profit DECIMAL(12,2),
    ShippingMode VARCHAR(30),
    PaymentMethod VARCHAR(30),
    Returned VARCHAR(10),
    Month VARCHAR(20),
    Year INT
);
DESC Sales;
USE salesdb;

SELECT COUNT(*) AS TotalRows
FROM cleaned_sales;
SELECT *
FROM cleaned_sales
LIMIT 10;
SELECT SUM(Sales) AS TotalSales
FROM cleaned_sales;
SELECT SUM(Profit) AS TotalProfit
FROM cleaned_sales;
SELECT AVG(Sales) AS AverageSales
FROM cleaned_sales;
RENAME TABLE cleaned_sales TO Sales;
drop table Sales;
SELECT COUNT(*) FROM cleaned_sales;
USE salesdb;

SHOW TABLES;
SELECT COUNT(*) AS TotalRows
FROM sales;
DROP TABLE sales;
USE salesdb;

SELECT COUNT(*) AS TotalRows
FROM sales;
SELECT SUM(Sales) AS TotalSales
FROM sales;
SELECT SUM(Profit) AS TotalProfit
FROM sales;
SELECT AVG(Sales) AS AverageSales
FROM sales;
SELECT MAX(Sales) AS HighestSale
FROM sales;
SELECT MIN(Sales) AS LowestSale
FROM sales;
SELECT Customer,
       SUM(Sales) AS TotalSales
FROM sales
GROUP BY Customer
ORDER BY TotalSales DESC
LIMIT 10;
SELECT State,
       SUM(Sales) AS TotalSales
FROM sales
GROUP BY State
ORDER BY TotalSales DESC;
SELECT Category,
       SUM(Sales) AS TotalSales
FROM sales
GROUP BY Category
ORDER BY TotalSales DESC;
SELECT PaymentMethod,
       COUNT(*) AS TotalOrders
FROM sales
GROUP BY PaymentMethod;
SELECT ShippingMode,
       COUNT(*) AS TotalOrders
FROM sales
GROUP BY ShippingMode;
SELECT Returned,
       COUNT(*) AS TotalOrders
FROM sales
GROUP BY Returned;
SELECT Month,
       SUM(Sales) AS TotalSales
FROM sales
GROUP BY Month
ORDER BY Month;
SELECT Year,
       SUM(Sales) AS TotalSales
FROM sales
GROUP BY Year;
SELECT USER();
SELECT USER(), CURRENT_USER();
SELECT user, host, plugin
FROM mysql.user
WHERE user = 'root';