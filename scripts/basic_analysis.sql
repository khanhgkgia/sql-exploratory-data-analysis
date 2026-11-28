/*
=======================================================================================================================
Cummulative analysis
=======================================================================================================================
Calculate running total of sales by month
=======================================================================================================================
*/
SELECT 
*,
SUM(month_sales) OVER(ORDER BY months) AS running_sale
FROM 
(
SELECT
DATETRUNC(month, order_date) AS months,
SUM(sales_amount) AS month_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month, order_date)
)t;
/* 
=======================================================================================================================
Performance analysis
=======================================================================================================================
Analyse yearly performance of porducts by comparing their sales
to average sales performance of product and previous year's sales
=======================================================================================================================
*/
--Yearly performance table
WITH yearly_table AS
(
SELECT
YEAR(f.order_date) AS years,
p.product_name,
SUM(f.sales_amount) AS yearly_sales
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p ON f.product_key = p.product_key
WHERE order_date IS NOT NULL
GROUP BY YEAR(f.order_date), p.product_name
)
--Comparision with average sales performance of product and previous year's sales
SELECT *,
--Average comparision
AVG(yearly_sales) OVER (PARTITION BY product_name) avg_yearly_sales,
yearly_sales - AVG(yearly_sales) OVER (PARTITION BY product_name) dif_avg,
CASE 
WHEN yearly_sales - AVG(yearly_sales) OVER (PARTITION BY product_name) > 0 THEN 'above avg'
WHEN yearly_sales - AVG(yearly_sales) OVER (PARTITION BY product_name) < 0 THEN 'below avg'
ELSE 'avg'
END AS compared_to_avg,
--Previous year comparision
LAG(yearly_sales) OVER (PARTITION BY product_name ORDER BY years) sales_last_year,
yearly_sales - LAG(yearly_sales) OVER (PARTITION BY product_name ORDER BY years) diff_last_year,
CASE 
WHEN yearly_sales - LAG(yearly_sales) OVER (PARTITION BY product_name ORDER BY years) > 0 THEN 'increase'
WHEN yearly_sales - LAG(yearly_sales) OVER (PARTITION BY product_name ORDER BY years) < 0 THEN 'decrease'
ELSE 'unchange'
END AS compared_to_last_year
FROM yearly_table
ORDER BY product_name, years;

/*
=======================================================================================================================
Part by whole analysis
=======================================================================================================================
Which category contributes the most to overall sales
=======================================================================================================================
*/
WITH category_sales AS (
SELECT 
category,
SUM(COALESCE(sales_amount, 0)) total_sales
FROM gold.dim_products p
LEFT JOIN gold.fact_sales f
ON p.product_key = f.product_key
WHERE category IS NOT NULL 
GROUP BY category
)
SELECT 
*,
SUM(total_sales) OVER() all_sales,
ROUND((CAST(total_sales AS FLOAT) / SUM(total_sales) OVER()) * 100, 2) AS percentage_
FROM category_sales;