/*
Check Total Records
*/
SELECT TOP 10 *
FROM online_retail;

/*
Count
*/
SELECT COUNT(*) AS total_rows
FROM online_retail;


SELECT *
FROM online_retail;

/*
Check Unique Customers
*/
SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM online_retail;

/*
Total Revenue of the Business
*/
SELECT
SUM(Quantity * UnitPrice) AS total_revenue
FROM online_retail;

/*
Top 10 Customers (Highest Spending)
*/
SELECT TOP 10
CustomerID,
SUM(Quantity * UnitPrice) AS total_spent
FROM online_retail
GROUP BY CustomerID
ORDER BY total_spent DESC;

/*
Most Popular Products
*/
SELECT TOP 10
Description,
SUM(Quantity) AS total_quantity_sold
FROM retail_sales
GROUP BY Description
ORDER BY total_quantity_sold DESC;

/*
Customer Purchase Frequency
*/
SELECT
CustomerID,
COUNT(DISTINCT InvoiceNo) AS purchase_frequency
FROM online_retail
GROUP BY CustomerID
ORDER BY purchase_frequency DESC;

/*
Customer Recency (Last Purchase)
*/
SELECT
CustomerID,
MAX(InvoiceDate) AS last_purchase_date
FROM retail
GROUP BY CustomerID;

/*
RFM Dataset (Core Query)
*/
SELECT
CustomerID,
SUM(Quantity * UnitPrice) AS monetary,
COUNT(DISTINCT InvoiceNo) AS frequency,
MAX(InvoiceDate) AS last_purchase
FROM online_retail
GROUP BY CustomerID;

/*
Customer Segmentation
*/
SELECT
CustomerID,
SUM(Quantity * UnitPrice) AS monetary,
COUNT(DISTINCT InvoiceNo) AS frequency,
CASE
WHEN SUM(Quantity * UnitPrice) > 5000 THEN 'VIP Customer'
WHEN SUM(Quantity * UnitPrice) BETWEEN 1000 AND 5000 THEN 'Loyal Customer'
ELSE 'Regular Customer'
END AS customer_segment
FROM online_retail
GROUP BY CustomerID;

/*
Rank Customers by Spending (RANK)
*/
SELECT
CustomerID,
SUM(Quantity * UnitPrice) AS total_spent,
RANK() OVER (ORDER BY SUM(Quantity * UnitPrice) DESC) AS customer_rank
FROM online_retail
GROUP BY CustomerID;

/*
Rank Products Within Each Country (PARTITION BY)
*/
SELECT
Country,
Description,
SUM(Quantity) AS total_sales,
RANK() OVER (
PARTITION BY Country
ORDER BY SUM(Quantity) DESC
) AS product_rank
FROM online_retail
GROUP BY Country, Description;

/*
Dense Rank for Top Customers (DENSE_RANK)
*/
SELECT
CustomerID,
SUM(Quantity * UnitPrice) AS total_spent,
DENSE_RANK() OVER (ORDER BY SUM(Quantity * UnitPrice) DESC) AS rank_position
FROM online_retail
GROUP BY CustomerID;