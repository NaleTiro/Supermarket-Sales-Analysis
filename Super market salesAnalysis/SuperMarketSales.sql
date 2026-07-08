CREATE DATABASE SupermarketSalesAnalysis;
GO

USE SupermarketSalesAnalysis;
GO
CREATE TABLE supermarket_sales (
    InvoiceID VARCHAR(20),
    Branch CHAR(1),
    City VARCHAR(50),
    CustomerType VARCHAR(20),
    Gender VARCHAR(10),
    ProductLine VARCHAR(100),
    UnitCost DECIMAL(10,2),
    Quantity INT,
    Tax5Percent DECIMAL(10,3),
    Revenue DECIMAL(10,2),
    SaleDate DATE,
    SaleTime TIME,
    PaymentMethod VARCHAR(20),
    COGS DECIMAL(10,2),
    GrossMarginPercentage DECIMAL(10,6),
    GrossIncome DECIMAL(10,3),
    Rating DECIMAL(3,1),
    Month VARCHAR(20),
    DayOfWeek VARCHAR(20),
    CostCategory VARCHAR(20)
);
SELECT * FROM supermarket_sales;
SELECT COUNT(*) AS TotalRows
FROM supermarket_sales;
SELECT TOP 10 *
FROM supermarket_sales;
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT DB_NAME() AS CurrentDatabase;
SELECT name
FROM sys.tables;
SELECT COUNT(*) AS TotalRows
FROM dbo.supermarket_sales_cleaned;

--1.Total Revenue
SELECT
    SUM(Revenue) AS TotalRevenue
FROM dbo.supermarket_sales_cleaned;

--2.Total Transactions
SELECT
    COUNT(*) AS TotalTransactions
FROM dbo.supermarket_sales_cleaned;

--3.Average Transaction Value
SELECT
    AVG(Revenue) AS AverageTransactionValue
FROM dbo.supermarket_sales_cleaned;

--4.Total Revenue by Branch
SELECT
    Branch,
    SUM(Revenue) AS TotalRevenue
FROM dbo.supermarket_sales_cleaned
GROUP BY Branch
ORDER BY TotalRevenue DESC;

--5.Total Revenue by City
SELECT
    City,
    SUM(Revenue) AS TotalRevenue
FROM dbo.supermarket_sales_cleaned
GROUP BY City
ORDER BY TotalRevenue DESC;
--6.Sales by product Lune
SELECT
    product_line,
    SUM(revenue) AS TotalRevenue
FROM dbo.supermarket_sales_cleaned
GROUP BY product_line
ORDER BY TotalRevenue DESC;

SELECT TOP 1 *
FROM dbo.supermarket_sales_cleaned;

--7.Average rating by product line
SELECT
    product_line,
    ROUND(AVG(rating), 2) AS AverageRating
FROM dbo.supermarket_sales_cleaned
GROUP BY product_line
ORDER BY AverageRating DESC;
--8.Revenue by Payment Method
SELECT
    payment_method,
    SUM(revenue) AS TotalRevenue
FROM dbo.supermarket_sales_cleaned
GROUP BY payment_method
ORDER BY TotalRevenue DESC;
--9.Revenue by Customer Type
SELECT
    customer_type,
    SUM(revenue) AS TotalRevenue
FROM dbo.supermarket_sales_cleaned
GROUP BY customer_type
ORDER BY TotalRevenue DESC;
--10.Revenue by month
SELECT
    Month,
    SUM(revenue) AS TotalRevenue
FROM dbo.supermarket_sales_cleaned
GROUP BY Month
ORDER BY TotalRevenue DESC;
