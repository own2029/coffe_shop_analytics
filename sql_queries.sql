-- Data Analytics for coffe_shop database

-- Define the database
CREATE DATABASE coffee_shop;
USE coffee_shop;

-- Adding all the tables manually & making PK and FK manually also and creating the relastionship among them.ALTER

-- Shows the tables
SELECT * FROM city;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM sales;

-- Q1. Coffe Consumers Count
-- How many peaople in each city are estimated to consume coffee, given that 25% of the population does!
SELECT city_name,
		round((population * 0.25)/1000000,2) AS coffee_consumed_by_population,
        city_rank
FROM city
ORDER BY 2 DESC;


-- Q2. Total Revenue from Coffee Sales
-- What is the total revenue generated from coffee sales across all cities in the last quarter of 2023?

SELECT ct.city_name, sum(s.total) total_sales
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
JOIN city ct
ON c.city_id = ct.city_id
WHERE year(sale_date) = 2023 and quarter(sale_date)=4
GROUP BY 1
ORDER BY 2;

-- Q3. Sales Count for Each Product
-- How many units of each coffee product have been sold?

SELECT products.product_name, count(sales.product_id) 
FROM sales
JOIN products
ON sales.product_id = products.product_id
GROUP BY sales.product_id
ORDER BY 2 DESC;


-- Q4. Average Sales Amount per City
-- What is the average sales amount per customer in each city?

SELECT ct.city_name, 
sum(s.total) total_sales,
COUNT(DISTINCT c.customer_id) AS no_customers,
round(sum(s.total) / COUNT(DISTINCT c.customer_id),2) AS avg_price
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
JOIN city ct
ON c.city_id = ct.city_id
GROUP BY 1
ORDER BY 2 desc;

-- Q5. City Population and Coffee Consumers
-- Provide a list of cities along with their populations and estimated coffee consumers.
WITH cte_1 AS(
	SELECT city_name, 
	round((population * 0.25) / 1000000, 2) AS coffee_consumers_in_millions 
	FROM city
),
cte_2 AS(
	select ct.city_name as city_name,
	COUNT(Distinct c.customer_id) as customer_numbers
	from sales s
	join customers c
	on s.customer_id = c.customer_id
	join city ct
	on c.city_id = ct.city_id
	group by city_name
	order by 1 asc
) 
SELECT cte_1.city_name, cte_1.coffee_consumers_in_millions,
cte_2.customer_numbers
FROM cte_1
JOIN cte_2 ON cte_1.city_name = cte_2.city_name
order by 2 desc;


-- Q6. Top Selling Products by City
--  What are the top 3 selling products in each city based on sales volume?
select * from (
select city_name,
product_name,
count(sale_id) as total_orders,
DENSE_RANK() OVER(PARTITION BY city_name ORDER BY count(sale_id) DESC) AS top_rank 
from sales s
join products p
on s.product_id = p.product_id
join customers c
on s.customer_id = c.customer_id
join city ct
on c.city_id = ct.city_id
group by 1, 2
order by 1 asc,3 desc) as ranking
where top_rank <= 3;

-- Q7. Customer Segmentation by City
-- How many unique customers are there in each city who have purchased coffee products?
select ct.city_name as city_name,
COUNT(Distinct c.customer_id) as customer_numbers
from sales s
join customers c
on s.customer_id = c.customer_id
join city ct
on c.city_id = ct.city_id
where s.product_id IN (1,2,3,4,5,6,7,8,9,10,11,12,13,14)
group by city_name
order by 1 asc;


-- Q8. Average Sale vs Rent
-- Find each city and their average sale per customer and avg rent per customer
WITH cte_1 AS(
select ct.city_name, 
round(sum(total)/ count(distinct c.customer_id), 2) avg_sell,
count(distinct c.customer_id) customers
from sales s
join customers c
on s.customer_id = c.customer_id
join city ct
on c.city_id = ct.city_id
group by ct.city_name
),
cte_2 AS(
select city_name, 
estimated_rent
from city 
) 
select cte_1.city_name, avg_sell, customers, 
round(estimated_rent/cte_1.customers,2) AS avg_rent
from cte_1 
join cte_2 on cte_1.city_name = cte_2.city_name
order by 4 desc
;

-- 9. Monthly Sales Growth
-- Sales growth rate: Calculate the percentage growth (or decline) in sales over different time periods (monthly).
WITH previous AS(
select city_name,
month(sale_date) as month,
year(sale_date) as year,
sum(s.total) as cr_sale
from sales s
join customers c
on s.customer_id = c.customer_id
join city ct
on c.city_id = ct.city_id
group by 1,2,3
order by 1,3,2
), 
growth_ratio AS (
SELECT 
city_name, month,
year,
cr_sale,
LAG(cr_sale, 1) OVER(PARTITION BY city_name order by year, month) as last_year_sale 
FROM previous
)
select city_name, 
month, year, 
cr_sale, 
last_year_sale ,
round((cr_sale - last_year_sale)/last_year_sale, 2) * 100 as growth
from growth_ratio
;


-- Q10. Market Potential Analysis
-- Identify top 3 city based on highest sales, return city name, total sale, total rent, total customers, estimated coffee consumer
WITH cte_1 AS(
select ct.city_name, 
round(sum(total)/ count(distinct c.customer_id), 2) avg_sell,
sum(total) as total_revenue,
count(distinct c.customer_id) customers
from sales s
join customers c
on s.customer_id = c.customer_id
join city ct
on c.city_id = ct.city_id
group by ct.city_name
),
cte_2 AS(
select city_name, 
estimated_rent,
population * 0.25 as est_coffee_consumers
from city 
) 
select cte_1.city_name, 
avg_sell, 
total_revenue,
estimated_rent as total_rent,
customers, 
round(estimated_rent/cte_1.customers,2) AS avg_rent,
est_coffee_consumers
from cte_1 
join cte_2 on cte_1.city_name = cte_2.city_name
order by 3 desc
LIMIT 3;











