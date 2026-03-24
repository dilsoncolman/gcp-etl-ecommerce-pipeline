## 📊 Project Preview

![Preview](images/monthly_trend.png)

# 📊 E-commerce Data Pipeline (GCP + BigQuery)

This project demonstrates an end-to-end data pipeline built using Google Cloud Platform (GCP) and BigQuery to process and analyze e-commerce data.

---

## 🚀 Overview

The goal of this project is to simulate a real-world ETL pipeline:

- Ingest raw data into the cloud  
- Store and manage data in BigQuery  
- Clean and transform the dataset  
- Perform business analysis using SQL  

---

## 🧱 Architecture


Local CSV → Cloud Storage → BigQuery (Raw Table) → BigQuery (Clean Table) → Analysis


---

## 📦 Dataset

- Source: UCI Online Retail Dataset  
- ~500,000 transactions  
- Includes product, customer, and country data  

---

## 🔄 ETL Process

### 1. Data Ingestion
- Uploaded CSV file to Google Cloud Storage

### 2. Data Loading
- Loaded raw dataset into BigQuery table: `retail`

### 3. Data Transformation
Created a cleaned table using SQL:

- Removed null CustomerIDs  
- Filtered invalid transactions (negative or zero values)  
- Created a new `Revenue` column  

```sql
CREATE OR REPLACE TABLE ecommerce_analysis.retail_clean AS
SELECT
  InvoiceNo,
  StockCode,
  Description,
  Quantity,
  InvoiceDate,
  UnitPrice,
  CustomerID,
  Country,
  Quantity * UnitPrice AS Revenue
FROM ecommerce_analysis.retail
WHERE CustomerID IS NOT NULL
  AND Quantity > 0
  AND UnitPrice > 0;

  ```

## 🧹 Data Quality Handling

- Removed null CustomerIDs  
- Filtered negative quantities (returns)  
- Removed invalid prices  


📊 Analysis
🌍 Revenue by Country

![Revenue by Country](images/revenue_by_country.png)


This analysis shows that the United Kingdom dominates total revenue, significantly outperforming all other countries. This indicates a strong core market and suggests that business strategies may be highly dependent on UK performance.

📦 Top Products by Revenue

![Top Products](images/top_products.png)


A small group of products generates a large share of total revenue. Items like decorative and seasonal products appear frequently, indicating strong demand for specific categories.

📈 Monthly Revenue Trend

![Monthly Trend](images/monthly_trend.png)

Revenue shows a clear upward trend over time, with significant peaks in the final months of the year. This suggests strong seasonality, likely driven by holiday shopping periods.

👑 Top Customers

![Top Customer](images/top_customers.png)

A small number of customers are responsible for a disproportionately large share of total revenue. This highlights the importance of customer retention and high-value customer targeting.

🔍 Key Insights

The United Kingdom is the dominant revenue source
Revenue is highly concentrated in a small number of products
There is clear seasonality, with strong growth toward year-end
A small group of customers drives a large portion of total revenue

🛠️ Tools & Technologies

Google Cloud Storage
BigQuery
SQL

🎯 Conclusion

This project demonstrates how to build a simple yet realistic data pipeline in the cloud, transforming raw data into structured insights that can support business decision-making.

## 🧾 SQL Queries

All analysis queries used in this project are available in the `queries.sql` file.