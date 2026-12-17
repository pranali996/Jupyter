USE AmazonSaleDB;

-- Database Table Check
SELECT TOP 10*
FROM amazon_sales_data;

-- Total sales Analysis
SELECT
ROUND(SUM(Amount),2) AS Total_Sales
FROM amazon_sales_data;

-- Total Order Analysis
SELECT
COUNT(DISTINCT [Order ID]) AS
Total_Orders
FROM amazon_sales_data;

-- Category-wise Sales Analysis
SELECT
Category,
ROUND(SUM(Amount),2) AS Total_Sales
FROM amazon_sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;

--Top 10 Best-Selling Products

SELECT TOP 10
SKU,
Category,
COUNT([Order ID]) AS Total_OrderS,
ROUND(SUM(Amount),2) AS Total_Sales
FROM amazon_sales_data
GROUP BY SKU, Category
ORDER BY Total_Sales DESC;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'amazon_sales_data';

-- Total Sales & Orders by Category
SELECT
Category,
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount), 2) AS Total_Sales
FROM amazon_sales_data
GROUP BY Category
ORDER BY Total_Sales DESC;

--Top 10 Cities by Sales
SELECT TOP 10
[ship-city],
[ship-state],
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount),2) AS Total_Sales
FROM amazon_sales_data
GROUP BY [ship-city],[ship-state]
ORDER BY Total_Sales DESC;

--Top 10 States by Sales
SELECT TOP 10
[ship-state],
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount), 2) AS Total_Sales
From amazon_sales_data
GROUP BY [ship-state]
ORDER BY Total_Sales DESC;

--Order Status Distribution
SELECT
Status,
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount), 2) AS Total_Amount
FROM amazon_sales_data
GROUP BY Status
ORDER BY Total_Orders DESC;

--Fulfilment Method Comparison
SELECT
Fulfilment,
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount), 2) AS Total_Sales
FROM amazon_sales_data
GROUP BY Fulfilment
ORDER BY Total_Sales DESC;

--B2B vs NON-B2B(B2C) Sales Analysis
SELECT
B2B,
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount), 2) AS Total_Sales,
ROUND(AVG(Amount), 2) AS Avg_Order_Value
FROM amazon_sales_data
GROUP BY B2B;

--Top SELLING sizes Analysis
SELECT
Size,
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount), 2) AS Total_Sales
FROM amazon_sales_data
GROUP BY Size
ORDER BY Total_Orders DESC;

--Sales Channel & Shipping Services
SELECT
[Sales Channel],
[ship-service-level],
COUNT([Order ID]) AS Total_Orders,
ROUND(SUM(Amount), 2) AS Total_Sales
FROM amazon_sales_data
GROUP BY [Sales Channel],[ship-service-level]
ORDER BY Total_Sales DESC;


