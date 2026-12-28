-- Business Question
-- ================================
-- TOTAL REVENUE
-- ================================
-- Total Revenue
SELECT SUM(Purchase_Amount_New) AS Total_Revenue
FROM cleaned_retail_sales;
-- Total Revenue and Rank For each Product
WITH Total_Product (Product, Total_Revenue) AS (
	SELECT Product,
		SUM(Purchase_Amount_New) AS Total_Revenue
	FROM cleaned_retail_sales
	GROUP BY Product
)
SELECT *,
	DENSE_RANK() OVER(
		ORDER BY Total_Revenue DESC
	) AS Ranking
FROM Total_Product
ORDER BY Ranking;

-- Total Revenue and Rank For each Category
WITH Total_Category (Correct_Category, Total_Revenue) AS (
	SELECT Correct_Category,
		SUM(Purchase_Amount_New) AS Total_Revenue
	FROM cleaned_retail_sales
	GROUP BY Correct_Category
)
SELECT *,
	RANK() OVER(
		ORDER BY Total_Revenue DESC
	) AS Ranking
FROM Total_Category
ORDER BY Ranking;

-- Total Revenue and Rank For each Payment Method
WITH Total_Payment_Method (Payment_Method, Total_Revenue) AS (
	SELECT Payment_Method,
		SUM(Purchase_Amount_New) AS Total_Revenue
	FROM cleaned_retail_sales
	GROUP BY Payment_Method
)
SELECT *,
	RANK() OVER(
		ORDER BY Total_Revenue DESC
	) AS Ranking
FROM Total_Payment_Method
ORDER BY Ranking;

-- Total Revenue and Rank by City
WITH Total_Revenue_City (City, Total_Revenue) AS (
	SELECT NULLIF(CITY, ''),
		SUM(Purchase_Amount_New) AS Total_Revenue
	FROM cleaned_retail_sales
	GROUP BY City
)
SELECT *,
	DENSE_RANK() OVER(
		ORDER BY Total_Revenue DESC
	) AS Ranking
FROM Total_Revenue_City
ORDER by Ranking;

-- Revenue for Order Status
SELECT NULLIF(Order_Status_Clean, ''),
	SUM(Purchase_Amount_New) AS Total_Revenue
FROM cleaned_retail_sales
GROUP BY Order_Status_Clean;
SELECT (
		SELECT SUM(Purchase_Amount_New)
		FROM cleaned_retail_sales
	) - (
		SELECT SUM(Purchase_Amount_New)
		FROM cleaned_retail_sales
		WHERE Order_Status_Clean = 'Cancelled'
	) AS Revenue_Excluding_Cancelled;

-- ================================
-- TOTAL Transactions
-- ================================
-- Total Purchase Value, Transaction Count and Ranking by Product and Order Status
SELECT Product,
	NULLIF(Order_Status_Clean, ''),
	SUM(Purchase_Amount_New),
	COUNT(Transaction_ID) AS Cancelled_Transactions,
	DENSE_RANK() OVER(
		PARTITION BY Order_Status_Clean
		ORDER BY SUM(Purchase_Amount_New) DESC
	) AS Ranking
FROM cleaned_retail_sales
GROUP BY Product,
	Order_Status_Clean
ORDER BY Order_Status_Clean,
	Ranking;
SELECT Product,
	COUNT(Product) AS Number_of_Product
FROM cleaned_retail_sales
GROUP BY Product
ORDER BY 2 DESC;

-- Cancellenation by Product
SELECT Product,
	Order_Status_Clean,
	COUNT(Order_Status_Clean) AS Total
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Cancelled'
GROUP BY Product
ORDER BY 3 DESC;

-- Cancellenation by location 
SELECT City,
	Order_Status_Clean,
	COUNT(Order_Status_Clean) AS Total
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Cancelled'
GROUP BY City
ORDER BY 3 DESC;

-- Cancellenation by Payment Method
SELECT Payment_Method,
	Order_Status_Clean,
	COUNT(Order_Status_Clean) AS Total
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Cancelled'
GROUP BY Payment_Method
ORDER BY 3 DESC;

-- Cancellenation by MONTH
SELECT YEAR(Transaction_Date_Clean) AS Year,
	MONTH(Transaction_Date_Clean) AS Month,
	COUNT(Transaction_ID) AS Cancelled_Transactions
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Cancelled'
GROUP BY YEAR(Transaction_Date_Clean),
	MONTH(Transaction_Date_Clean)
ORDER BY Year,
	Month;
SELECT COUNT(Order_Status_Clean)
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Cancelled';
SELECT COUNT(
		CASE
			WHEN Order_Status_Clean = 'Cancelled' THEN 1
		END
	) AS Cancelled_Transactions,
	COUNT(
		CASE
			WHEN Order_Status_Clean = 'Completed' THEN 1
		END
	) AS Completed_Transactions
FROM cleaned_retail_sales;

-- LAG AND LEAD
SELECT YEAR(Transaction_Date_Clean) AS Year,
	MONTH(Transaction_Date_Clean) AS Month,
	SUM(Purchase_Amount_New) AS Total_Revenue
FROM cleaned_retail_sales
GROUP BY YEAR(Transaction_Date_Clean),
	MONTH(Transaction_Date_Clean)
ORDER BY Year,
	Month;

WITH Previous_Revenue (Year, Month, Total_Revenue) AS (
	SELECT YEAR(Transaction_Date_Clean) AS Year,
		MONTH(Transaction_Date_Clean) AS Month,
		SUM(Purchase_Amount_New) AS Total_Revenue
	FROM cleaned_retail_sales
	WHERE Order_Status_Clean = 'Cancelled'
	GROUP BY YEAR(Transaction_Date_Clean),
		MONTH(Transaction_Date_Clean)
)
SELECT *,
	LAG(Total_Revenue) OVER(
		PARTITION BY Year
		ORDER BY Month
	) AS Pre
FROM Previous_Revenue;

SELECT *
FROM cleaned_retail_sales;

-- Total Amount of Completed Transactions
SELECT Order_Status_Clean,
	SUM(Purchase_Amount_New) AS Total
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Completed';

-- Total Amount of Cancelled Transactions
SELECT Order_Status_Clean,
	SUM(Purchase_Amount_New) AS Total
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Cancelled';

-- Total Amount of Pending Transactions
SELECT Order_Status_Clean,
	SUM(Purchase_Amount_New) AS Total
FROM cleaned_retail_sales
WHERE Order_Status_Clean = 'Pending';

SELECT *
FROM cleaned_retail_sales;

SELECT Transaction_ID
FROM cleaned_retail_sales;

-- this is change for practice
SELECT Order_Status_Clean FROM cleaned_retail_sales;