# Customer Segmentation using RFM Analysis (SQL)

## Project Overview

This project analyzes customer purchasing behavior using SQL on an online retail transaction dataset. The goal of the project is to understand customer spending patterns, identify high-value customers, and segment customers based on their purchasing behavior using RFM (Recency, Frequency, Monetary) analysis.

The analysis helps businesses identify their most valuable customers and develop targeted strategies to improve customer retention and revenue.

---

## Tools & Technologies

The following tools were used in this project:

* Microsoft SQL Server
* SQL (Data Analysis & Querying)
* Window Functions (RANK, DENSE_RANK, PARTITION BY)
* GitHub for project documentation

---

## Dataset


The dataset used in this project is the **Online Retail Dataset**, which contains transactional records from an online retail store including product details, quantities, prices, customer IDs, and purchase dates.

Due to GitHub file size limitations, the dataset is not included in this repository.

You can download the dataset from Kaggle using the link below:

Dataset Link:
https://www.kaggle.com/datasets/lakshmi25npathi/online-retail-dataset

After downloading the dataset, it can be imported into SQL Server to run the queries provided in the `sql_queries` folder.

The dataset contains transaction records from an online retail store. Each record represents a product purchase made by a customer.

Key columns include:

* InvoiceNo – Unique order number
* StockCode – Product code
* Description – Product name
* Quantity – Number of items purchased
* InvoiceDate – Purchase date
* UnitPrice – Price of each item
* CustomerID – Unique customer identifier
* Country – Customer location

The dataset contains **over 500,000 transaction records**.

---

## Analysis Performed

The SQL analysis in this project includes:

### Data Exploration

* Checking dataset structure
* Counting total records
* Identifying number of unique customers

### Revenue Analysis

* Calculating total revenue generated
* Identifying top spending customers

### Product Performance

* Finding the most popular products based on quantity sold

### Customer Behavior Analysis

* Measuring customer purchase frequency
* Identifying customers with the highest transaction counts

### RFM Analysis

RFM analysis was performed to understand customer value using three key metrics:

* **Recency** – When a customer last made a purchase
* **Frequency** – How often a customer purchases
* **Monetary** – Total spending of a customer

### Customer Segmentation

Customers were segmented into categories such as:

* VIP Customers
* Loyal Customers
* Regular Customers

---

## Advanced SQL Techniques Used

This project demonstrates several important SQL techniques:

* Aggregate functions (SUM, COUNT, MAX)
* GROUP BY analysis
* CASE statements for segmentation
* Window functions including:

  * RANK()
  * DENSE_RANK()
  * PARTITION BY

These techniques allow deeper analysis of customer behavior and sales patterns.

---

## Key Insights

Some important insights discovered from the analysis include:

* A small group of customers contributes a large portion of total revenue.
* Certain products dominate overall sales volume.
* Some customers make frequent purchases and represent loyal customers.
* Customer segmentation helps identify high-value customers for targeted marketing strategies.

---

## Project Structure

```
sql-customer-segmentation
│
├── dataset
│     online_retail.csv
│
├── sql_queries
│     rfm_analysis.sql
│
├── insights
│     insights.md
│
└── README.md
```

---

## Conclusion

This project demonstrates how SQL can be used to perform business analytics and customer segmentation. By applying RFM analysis and advanced SQL techniques, businesses can better understand customer behavior and develop strategies to improve customer retention and profitability.
