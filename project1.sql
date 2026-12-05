CREATE DATABASE p1_retail_db;

CREATE TABLE retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,	
    sale_time TIME,
    customer_id INT,	
    gender VARCHAR(10),
    age INT,
    category VARCHAR(35),
    quantity INT,
    price_per_unit FLOAT,	
    cogs FLOAT,
    total_sale FLOAT
);




Select * from retail_sales;

---Data cleaning
Select * from retail_sales
where transactions_id is Null
	or
	sale_date is Null
	or
	Sale_time is Null
	or
	customer_id is Null
	or
	gender is Null 
	or
	age is Null
	or
	category is Null	
	or
	quantiy is Null	
	or
	price_per_unit	is Null
	or
	cogs is Null
	or
	total_sale is Null
;



Delete from retail_sales
where transactions_id is Null
	or
	sale_date is Null
	or
	Sale_time is Null
	or
	customer_id is Null
	or
	gender is Null 
	or
	age is Null
	or
	category is Null	
	or
	quantiy is Null	
	or
	price_per_unit	is Null
	or
	cogs is Null
	or
	total_sale is Null
;


--Data Exploration

--How many sales we have
select count (*) as total_sale from retail_sales 



--How many unique customers we have?
select count (Distinct customer_id) as total_sale from retail_sales 




--How many unique category we have?
select Distinct category as total_sale from retail_sales 


-- Data Analysis & Business Key Problems and answers

--Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'
--Q2. Write a SQL query to retrieve all transactions where the category is "Clothing" and the quantity is more than 4 and on the month of NOV-2022.
--Q3. Write a SQL query to calculate the total sales (total_sale) for each category.
--Q4. Write a SQL query to find the average age of customers who purchased items from the .
--Q5. Write a SQL query to find all transactions where the total_sales is grater than 1000.
--Q6. Write a SQL query to find the total number of  transactions (transaction_id) made by each gender in each category.
--Q7. Write a SQL query to calculate the average sale for each month. Find out the best selling month in each year.
--Q8. Write a SQL query to find the top 5 customers based in the highest total sales
--Q9. Write a SQL query to find the number of unique customers who purchased items from each category .
--Q10. Write a SQL query to create each shift and number of orders (Example morning<=12,Afternoon between 12&17, Evening >17)




--Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'

Select * from retail_sales 
where sale_date='2022-11-05' ;


--Q2. Write a SQL query to retrieve all transactions where the category is "Clothing" and the quantity is more than 4 and on the month of NOV-2022.
	

Select * from retail_sales 
where category='Clothing'
and
quantiy>=4
and
sale_date between'2022-11-01' and '2022-11-30';


--Q3. Write a SQL query to calculate the total sales (total_sale) for each category.
	
	Select category , sum(total_sale) as sales , count(*) as total_orders from retail_sales 
	group by category ; 
	

--Q4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

	select category , round(avg(age),2) as average_age from retail_sales 
	where category='Beauty'
	group by category;


--Q5. Write a SQL query to find all transactions where the total_sales is grater than 1000.

	select * from retail_sales
	where total_sale > 1000

--Q6. Write a SQL query to find the total number of  transactions (transaction_id) made by each gender in each category.

	select category , gender, 
	count(transactions_id) as total_trans from retail_sales
	group by gender , category 
	order by gender , category ;



--Q7. Write a SQL query to calculate the average sale for each month. Find out the best selling month in each year.


	SELECT
    EXTRACT(YEAR FROM sale_date) AS year,
    EXTRACT(MONTH FROM sale_date) AS month,
    AVG(total_sale) AS average_sales
FROM retail_sales
GROUP BY
    EXTRACT(YEAR FROM sale_date),
    EXTRACT(MONTH FROM sale_date)
ORDER BY year, month;



WITH monthly_sales AS (
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        sum(total_sale) AS monthly_sales
    FROM retail_sales
    GROUP BY
    EXTRACT(YEAR FROM sale_date),
    EXTRACT(MONTH FROM sale_date)
),
ranked_sales AS (
    SELECT *,
           RANK() OVER (
               PARTITION BY year
               ORDER BY monthly_sales DESC
           ) AS sales_rank
    FROM monthly_sales
)
SELECT *
FROM ranked_sales
WHERE sales_rank = 1;




--Q8. Write a SQL query to find the top 5 customers based in the highest total sales

	select customer_id , sum(total_sale) as sales from retail_sales
	group by customer_id 
	order by sales desc
	limit 5 
	;



--Q9. Write a SQL query to find the number of unique customers who purchased items from each category .

	select category, count(distinct customer_id) from retail_sales
	group by category ;




--Q10. Write a SQL query to create each shift and number of orders (Example morning<=12,Afternoon between 12&17, Evening >17)

	Select
	case
		when extract(hour from sale_time) <12 then 'Morning'
		when extract(hour from sale_time) Between 12 and 17 then 'Afternoon'
		else 'Evening'
		end as shift ,
	
	count(transactions_id) as total_order
	from retail_sales
	group by shift 
	order by shift ;
		

