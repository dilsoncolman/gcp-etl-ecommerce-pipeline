-- Revenue by Country
SELECT
  Country,
  ROUND(SUM(Revenue), 2) AS total_revenue
FROM
  ecommerce_analysis.retail_clean
GROUP BY
  Country
ORDER BY
  total_revenue DESC
LIMIT 10;

-- Top Products
SELECT
  Description,
  ROUND(SUM(Revenue), 2) AS total_revenue
FROM
  ecommerce_analysis.retail_clean
GROUP BY
  Description
ORDER BY
  total_revenue DESC
LIMIT 10;

-- Monthly Trend
SELECT
  FORMAT_DATE('%Y-%m', DATE(InvoiceDate)) AS month,
  ROUND(SUM(Revenue), 2) AS total_revenue
FROM
  ecommerce_analysis.retail_clean
GROUP BY
  month
ORDER BY
  month;

-- Top Customers
SELECT
  CAST(CustomerID AS STRING) AS CustomerID,
  ROUND(SUM(Revenue), 2) AS total_revenue
FROM
  ecommerce_analysis.retail_clean
GROUP BY
  CustomerID
ORDER BY
  total_revenue DESC
LIMIT 10;