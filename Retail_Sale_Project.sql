create database Retail_Sales_Analysis;
use Retail_Sales_Analysis;
create table retail_sales
(
   transactions_id int primary key,	
   sale_date date,
   sale_time time,
   customer_id int,
   gender varchar(20),
   age int,
   category varchar(20),
   quantiy int,
   price_per_unit float,
   cogs float,
   total_sale float
);

select *from retail_sales;

select count(*) from retail_sales;

/*Data Cleaning*/

select *from retail_sales
where 
transactions_id is null
or
sale_date is null
or
sale_time is null
or
customer_id is null
or
gender is null
or
age is null
or
category is null
or
quantiy is null
or
price_per_unit is null
or
cogs is null
or
total_sale is null;

delete from retail_sales
where 
transactions_id is null
or
sale_date is null
or
sale_time is null
or
customer_id is null
or
gender is null
or
age is null
or
category is null
or
quantiy is null
or
price_per_unit is null
or
cogs is null
or
total_sale is null;

/*Data Exploration*/
/* How many sales we have? */
select count(*) as total_sale from retail_sales;

/* How many unique customers we have? */
select count(distinct customer_id) as total_sale from retail_sales;

select distinct category from retail_sales;

/* Data Analysis And Business Key Problems And Answers */

/* Q1.Write a SQL query to retrive all columns from sales made on 2022-11--05 */
select *from retail_sales
where
sale_date='2022-11--05';

/* Q2.write a SQL query to retrive all transactions where the category is 'clothing' and the quantity sold is more than 10 in the month of nov-2022 */
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND quantiy > 3
  AND sale_date >= '2022-11-01'
  AND sale_date < '2022-12-01';
  
  
  /* Q3.Write a SQL query to calculate the total Sales (total_sale) for each category.*/

SELECT
    category,
    SUM(quantiy * price_per_unit) AS total_sale
FROM retail_sales
GROUP BY category;

/* Q4.Write a SQL Query to find all transactions where the total sale is greater than 1000. */
  
  SELECT *
FROM retail_sales
WHERE (Quantiy * price_per_unit) > 1000;

/* Q5.Write a SQL Query to find the average age of custemers who perchased itemes from the 'beauty' category  */

SELECT
    AVG(age) AS average_age
FROM retail_sales
WHERE category = 'Beauty';

/* Q6.Write a SQL Query to find the total number of transactions(transaction_id)made by each gender in each category. */

SELECT
    gender,
    category,
    COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY
    gender,
    category;
    
    /* Q7.Write a SQL Query to calculate the average sale from each month.find out the best selling month in each year */
   /* 1.Calculate average sales for each month*/
   SELECT
    YEAR(sale_date) AS year,
    MONTH(sale_date) AS month,
    AVG(total_sale) AS average_sales
FROM retail_sales
GROUP BY
    YEAR(sale_date),
    MONTH(sale_date)
ORDER BY
    year,
    month;
    
    /*2.Find the best-selling month in each year*/
    WITH monthly_sales AS (
    SELECT
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        SUM(total_sale) AS total_sales
    FROM retail_sales
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
),
ranked_months AS (
    SELECT
        year,
        month,
        total_sales,
        RANK() OVER (
            PARTITION BY year
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM monthly_sales
)
SELECT
    year,
    month,
    total_sales
FROM ranked_months
WHERE sales_rank = 1
ORDER BY year;
    
 /* Q8.Write a SQL Query to find the top 5 customers based on the highest total sale.  */  
 
 SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

/* Q9.Write a SQL Query to find the number of unique customers who perchased items from each category. */

SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers DESC;

/*Q10.Write a SQL Query to create each shift and number of orders(Ex.morning<=12,afternoon between 12 & 17,evening>17).*/

SELECT
    CASE
        WHEN HOUR(sale_date) <= 12 THEN 'Morning'
        WHEN HOUR(sale_date) BETWEEN 13 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(DISTINCT transactions_id) AS total_orders
FROM retail_sales
GROUP BY shift
ORDER BY total_orders DESC;

SELECT sale_date,
       HOUR(sale_date) AS sale_hour
FROM retail_sales
LIMIT 10;

SELECT
    CASE
        WHEN HOUR(sale_date) <= 12 THEN 'Morning'
        WHEN HOUR(sale_date) <= 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(DISTINCT transactions_id) AS total_orders
FROM retail_sales
GROUP BY
    CASE
        WHEN HOUR(sale_date) <= 12 THEN 'Morning'
        WHEN HOUR(sale_date) <= 17 THEN 'Afternoon'
        ELSE 'Evening'
    END;

DESCRIBE retail_sales;

SELECT
    CASE
        WHEN HOUR(sale_time) <= 12 THEN 'Morning'
        WHEN HOUR(sale_time) <= 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(DISTINCT transactions_id) AS total_orders
FROM retail_sales
GROUP BY shift
ORDER BY total_orders DESC;








