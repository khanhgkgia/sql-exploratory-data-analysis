# SQL Exploratory Data Analysis (EDA) Project

## Project Overview

This project focuses on analyzing sales data and customer behavior using SQL Server. The objective is to explore business performance, identify sales trends, and generate customer-level insights through SQL queries.

The analysis uses a Gold-layer data model consisting of fact and dimension tables.

## Objectives

- Analyze cumulative sales trends over time.
- Evaluate yearly product sales performance.
- Compare product sales against historical averages and previous-year performance.
- Segment customers based on purchasing behavior and age.
- Develop a customer report containing important business KPIs.

## Tools & Technologies

- **Database:** Microsoft SQL Server
- **Language:** T-SQL
- **IDE:** SQL Server Management Studio (SSMS)
- **Version Control:** Git and GitHub

## Database Tables

The project uses the following Gold-layer tables:

| Table | Description |
|---|---|
| gold.fact_sales | Sales transactions |
| gold.dim_customers | Customer information |
| gold.dim_products | Product information |


## Analysis Performed

### 1. Cumulative Analysis
- Calculate monthly sales.
- Calculate running total of sales over time.
- Apply SQL window functions.

### 2. Performance Analysis
- Analyze yearly product sales.
- Compare yearly sales against average performance.
- Compare current-year sales with previous-year sales.

### 3. Part-to-Whole Analysis
- Analyze each product category's contribution to overall sales.
- Calculate total sales for each category.
- Calculate overall sales across all categories.
- Determine the percentage contribution of each category to total sales.
- Identify the categories contributing the most to overall revenue.

### 3. Customer Report
- Calculate total orders and sales.
- Calculate total products purchased.
- Measure customer lifespan.
- Segment customers into VIP, Regular, and New categories.
- Group customers by age.
- Calculate recency, average order value, and average monthly spend.

## Key SQL Techniques

- Common Table Expressions (CTEs)
- Aggregate Functions
- Window Functions
- LAG()
- CASE Statements
- Joins
- Date Functions
- Data Segmentation

## How to Use This Project

1. Set up Microsoft SQL Server.
2. Prepare the database and required Gold-layer tables.
3. Open the SQL scripts in SQL Server Management Studio.
4. Execute each script against the database containing the required tables.
5. Review the resulting analytical outputs.

## Project Status

This repository currently contains cumulative analysis, performance analysis, and customer reporting. Additional EDA analyses and product reporting can be added in future updates.

## Acknowledgments

This project is inspired by the SQL Data Analyst Portfolio Project by Data with Baraa.

Tutorial: https://www.youtube.com/watch?v=2jGhQpbzHes