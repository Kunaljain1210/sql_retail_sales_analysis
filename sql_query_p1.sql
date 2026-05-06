SELECT * FROM retail_store

--FINDING NULL VALUES
-- DATA CLEANING
SELECT * FROM retail_store
WHERE transactions_id  IS NULL
OR sale_date IS NULL
OR sale_time IS NULL
OR customer_id IS NULL
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR quantiy IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL


--Delete NULL value AND DATA CLEANING
DELETE FROM retail_store
WHERE transactions_id  IS NULL
OR sale_date IS NULL
OR sale_time IS NULL
OR customer_id IS NULL
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR quantiy IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL


--DATA EXPLORATION
-- HOW MANY SALES WE HAVE
SELECT COUNT(price_per_unit) AS total_saless FROM retail_store;

--HOW MANY CUSTOMR WE HAVE
SELECT COUNT(DISTINCT customer_id) AS total_customer FROM retail_store;

--Data Analysis Work
--Q1 Write a SQL query to retrieve all columns for sales made on '2022-11-05:

SELECT *
FROM retail_store
WHERE sale_date = '2022-11-05';

--Q2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
SELECT *
FROM retail_store
WHERE category = 'Clothing' 
	AND 
	quantiy >= 4 
	AND 
	TO_CHAR(sale_date, 'YYYY-MM') = '2023-11'


--Q3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT category, SUM(total_sale) AS sum_of_total_sale
FROM retail_store
GROUP BY category

--Q5 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category

SELECT category, ROUND(AVG(age)) AS Avg_age_of_Customer
FROM retail_store
WHERE category = 'Beauty'
GROUP BY category

--Q5 Write a SQL query to find all transactions where the total_sale is greater than 1000
SELECT *
FROM retail_store
WHERE total_sale >= 1000 


--Q6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category
SELECT category, gender, COUNT(*) AS total_trans
FROM retail_store
GROUP BY category, gender
ORDER BY 1


SELECT * FROM retail_store
--Q7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT 
       year,
       month,
    avg_sale
FROM 
(
SELECT 
	EXTRACT(YEAR FROM sale_date) AS year, 
	EXTRACT(MONTH FROM sale_date) AS month,
	AVG(total_sale) as avg_sale,
	RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) AS rnk
FROM retail_store
GROUP BY year, month
) AS t1
WHERE rnk = 1 

--Q8 Write a SQL query to find the top 5 customers based on the highest total sales
SELECT customer_id , SUM(total_sale) AS Total_Sale
FROM retail_store
GROUP BY 1
ORDER BY 2 DESC 
LIMIT 5

--Q9 Write a SQL query to find the number of unique customers who purchased items from each category
SELECT category, COUNT(DISTINCT customer_id) 
FROM retail_store
GROUP BY category

--Q10 Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
WITH my_cte
AS 
(
	SELECT *,
		CASE 
			WHEN EXTRACT(HOUR FROM sale_time) < 12  THEN 'Morning'
			WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
			ELSE 'Evening'
		END AS shift
	FROM retail_store
)
SELECT shift, COUNT(*) AS total_orders
FROM my_cte
GROUP BY shift


