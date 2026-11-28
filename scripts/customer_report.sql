/* 
=======================================================================================================================
Customer report
=======================================================================================================================
Highlights:
    1. Gathers essential fields such as names, ages, and transaction details.
	2. Segments customers into categories (VIP, Regular, New) and age groups.
    3. Aggregates customer-level metrics:
	   - total orders
	   - total sales
	   - total quantity purchased
	   - total products
	   - lifespan (in months)
    4. Calculates valuable KPIs:
	    - recency (months since last order)
		- average order value
		- average monthly spend 
=======================================================================================================================
*/
--Essential fields
WITH base_query AS
(
SELECT
f.order_number,
f.product_key,
f.order_date,
f.sales_amount,
c.customer_key,
CONCAT(first_name, ' ', last_name) AS customer_name,
DATEDIFF(YEAR, birthdate, GETDATE()) AS age
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON c.customer_key = f.customer_key
WHERE order_date IS NOT NULL
),
--Customer aggregation table
customer_aggregation AS
(
SELECT
customer_key,
customer_name,
age,
COUNT(DISTINCT order_number) AS total_order,
SUM(sales_amount) AS total_sales,
COUNT(DISTINCT product_key) AS total_product,
MIN(order_date) AS first_order,
MAX(order_date) AS last_order,
DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan
FROM base_query
GROUP BY 
customer_key,
customer_name,
age
)
--Customer segmentation
SELECT
customer_key,
customer_name,
age,
total_order,
total_sales,
total_product,
lifespan,
--Customer status
CASE
WHEN lifespan >= 12 AND total_sales > 5000 THEN 'VIP'
WHEN lifespan >= 12 AND total_sales <= 5000 THEN 'regular'
ELSE 'new'
END AS customer_segments,
--Age groups
CASE
WHEN age < 20 THEN 'below 20'
WHEN age BETWEEN 20 AND 50 THEN '20 - 50'
ELSE 'above 50'
END AS age_segments,
--Recency
DATEDIFF(MONTH, last_order, GETDATE()) AS recency,
--Average order value
CASE WHEN total_sales = 0 THEN 0
ELSE total_sales / total_order
END AS avg_order_value,
--Average monthly spend
CASE WHEN lifespan = 0 THEN total_sales
ELSE total_sales / lifespan
END AS avg_monthly_spend
FROM customer_aggregation
