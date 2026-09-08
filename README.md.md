# Pizza Sales Analysis Using SQL

## Project Overview

This project analyzes pizza sales data using MySQL. It examines order volume, revenue, product popularity, category performance, ordering patterns, and cumulative sales trends. The analysis is designed to help a pizza business understand its sales performance and make data-based decisions.

## Project Objectives

- Calculate total orders and total revenue.
- Identify the highest-priced and most frequently ordered pizzas.
- Compare pizza categories and sizes.
- Analyze order activity by hour and day.
- Measure each category's contribution to total revenue.
- Track cumulative revenue over time.
- Find the top-performing pizzas within each category.

## Tools Used

- MySQL
- MySQL Workbench
- SQL
- Excel, for viewing or preparing the source CSV files

## Database Structure

The analysis uses four related tables:

| Table | Description | Main columns |
|---|---|---|
| `orders` | Stores the date and time of each order | `order_id`, `order_date`, `order_time` |
| `order_details` | Stores the pizzas and quantities included in each order | `order_details_id`, `order_id`, `pizza_id`, `quantity` |
| `pizzas` | Stores pizza size and price information | `pizza_id`, `pizza_type_id`, `size`, `price` |
| `pizza_types` | Stores pizza names, categories, and ingredients | `pizza_type_id`, `name`, `category`, `ingredients` |

### Table Relationships

```text
orders.order_id
    -> order_details.order_id

order_details.pizza_id
    -> pizzas.pizza_id

pizzas.pizza_type_id
    -> pizza_types.pizza_type_id
```

## Business Questions Answered

1. What is the total number of orders placed?
2. What is the total revenue generated from pizza sales?
3. Which is the highest-priced pizza?
4. What is the most commonly ordered pizza size?
5. What are the top five most ordered pizza types, with their categories?
6. What is the total quantity ordered for each pizza category?
7. How are orders distributed by hour of the day?
8. What is the category-wise distribution of available pizza types?
9. What is the average number of pizzas ordered per day?
10. What are the top three pizza types based on revenue?
11. What percentage of total revenue does each pizza category contribute?
12. What is the cumulative revenue generated over time?
13. What are the top three pizzas in each category based on revenue?

## SQL Concepts Used

- `SELECT`, `WHERE`, `GROUP BY`, and `ORDER BY`
- Aggregate functions: `COUNT()`, `SUM()`, and `AVG()`
- `INNER JOIN`
- Common table expressions (CTEs)
- Window functions
- `DENSE_RANK()`
- Running totals
- Date and time functions
- Percentage calculations
- Result limiting with `LIMIT`

## Project File

The complete analysis is available in [`Pizza_Sales_Analysis.sql`](Pizza_Sales_Analysis.sql).

## How to Run the Project

1. Create a MySQL database for the pizza sales project.
2. Import the `orders`, `order_details`, `pizzas`, and `pizza_types` datasets.
3. Confirm that the table and column names match those listed above.
4. Open `Pizza_Sales_Analysis.sql` in MySQL Workbench.
5. Select the correct database with a `USE database_name;` statement if required.
6. Run each query separately and review its result.

## Expected Business Use

The query results can help the business:

- Promote pizzas that generate high revenue.
- Improve inventory planning using category and size demand.
- Schedule staff based on peak ordering hours.
- Create offers for popular pizzas and underperforming categories.
- Monitor daily sales growth through cumulative revenue.

## Note

The README does not include fixed numerical results because results depend on the imported dataset. Run the SQL queries against the pizza sales database to generate the final values and insights.

## Author

Pallavi Amrut
