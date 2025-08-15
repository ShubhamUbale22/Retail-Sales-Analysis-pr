use SQL_Sale_P1
select * from sale;

SELECT 
	COUNT(*)
	FROM sale;

--Data cleaning
SELECT * FROM sale 
WHERE transactions_id IS NULL;

SELECT * FROM sale
WHERE sale_date IS NULL

SELECT * FROM sale
WHERE 
    transactions_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantiy IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;

	--delete null record

	DELETE FROM sale
WHERE 
    transactions_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantiy IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;

	--DATA EXPLORATION
	--How many sales you have
	SELECT COUNT(*) AS TOTAL_SALE FROM sale
	
	--How Many Uniuque customers we have?
	select count(DISTINCT customer_id) as total_sale FROM sale

	Select distinct category from sale;

	-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

-- Q.7 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.8 Write a SQL query to find the number of unique customers who purchased items from each category.

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
SELECT * from sale
where sale_date= '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
SELECT *
FROM sale
WHERE
  category = 'Clothing'
  AND FORMAT(sale_date, 'yyyy-MM') = '2022-11'
  AND quantiy >= 4;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT
  category,
  SUM(TRY_CAST(total_sale AS DECIMAL(10,2))) AS net_sale,
  COUNT(*) AS total_orders
FROM sale
WHERE TRY_CAST(total_sale AS DECIMAL(10,2)) IS NOT NULL
GROUP BY category;



--Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

SELECT
    ROUND(AVG(age), 2) as avg_age
FROM sale
WHERE category = 'Beauty'

EXEC sp_help 'sale';
--change column data type

ALTER TABLE sale
ALTER COLUMN age int;

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.

SELECT * FROM sale
WHERE total_sale > 1000

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

SELECT 
    category,
    gender,
    COUNT(*) as total_trans
FROM sale
GROUP 
    BY 
    category,
    gender
ORDER BY 1

-- Q.7 Write a SQL query to find the top 5 customers based on the highest total sales 

SELECT TOP 5
    customer_id,
    SUM(CAST(total_sale AS DECIMAL(10,2))) AS total_sales
FROM sale
WHERE TRY_CAST(total_sale AS DECIMAL(10,2)) IS NOT NULL
GROUP BY customer_id
ORDER BY total_sales DESC;

-- Q.8 Write a SQL query to find the number of unique customers who purchased items from each category.


SELECT 
    category,    
    COUNT(DISTINCT customer_id) as cnt_unique_cs
FROM sale
GROUP BY category
