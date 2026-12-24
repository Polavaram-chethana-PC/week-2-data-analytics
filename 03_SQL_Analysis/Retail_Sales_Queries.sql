-- MySQL. Table: retail_sales (change names to match your data)

-- 1. Total sales
SELECT SUM(Amount) AS total_sales FROM retail_sales;

-- 2. Sales by state (top 10)
SELECT State, SUM(Amount) AS sales FROM retail_sales GROUP BY State ORDER BY sales DESC LIMIT 10;

-- 3. Sales by gender
SELECT Gender, COUNT(*) AS records, SUM(Amount) AS sales FROM retail_sales GROUP BY Gender;

-- 4. Sales by age group
SELECT Age_Group, SUM(Amount) AS sales FROM retail_sales GROUP BY Age_Group ORDER BY sales DESC;

-- 5. Sales by occupation
SELECT Occupation, SUM(Amount) AS sales FROM retail_sales GROUP BY Occupation ORDER BY sales DESC;

-- 6. Sales by zone
SELECT Zone, SUM(Amount) AS sales FROM retail_sales GROUP BY Zone ORDER BY sales DESC;

-- 7. Top product categories
SELECT Product_Category, SUM(Orders) AS orders, SUM(Amount) AS sales FROM retail_sales GROUP BY Product_Category ORDER BY sales DESC LIMIT 10;

-- 8. Unique customers and products
SELECT COUNT(DISTINCT User_ID) AS customers, COUNT(DISTINCT Product_ID) AS products FROM retail_sales;

