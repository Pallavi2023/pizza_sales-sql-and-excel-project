-- =============================================================
-- PIZZA SALES ANALYSIS USING SQL
-- Prepared by: Pallavi Amrut
-- Database: MySQL
--
-- Tables used:
--   orders(order_id, order_date, order_time)
--   order_details(order_details_id, order_id, pizza_id, quantity)
--   pizzas(pizza_id, pizza_type_id, size, price)
--   pizza_types(pizza_type_id, name, category, ingredients)
--
-- Relationship:
--   orders -> order_details -> pizzas -> pizza_types
-- =============================================================


-- Q1. What is the total number of orders placed?
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;


-- Q2. What is the total revenue generated from pizza sales?
SELECT ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details AS od
JOIN pizzas AS p
    ON od.pizza_id = p.pizza_id;


-- Q3. Which is the highest-priced pizza?
SELECT pt.name AS pizza_name,
       p.size,
       p.price
FROM pizzas AS p
JOIN pizza_types AS pt
    ON p.pizza_type_id = pt.pizza_type_id
ORDER BY p.price DESC
LIMIT 1;


-- Q4. What is the most commonly ordered pizza size?
SELECT p.size,
       SUM(od.quantity) AS total_quantity_ordered
FROM order_details AS od
JOIN pizzas AS p
    ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total_quantity_ordered DESC
LIMIT 1;


-- Q5. What are the top 5 most ordered pizza types, with their categories?
SELECT pt.name AS pizza_name,
       pt.category,
       SUM(od.quantity) AS total_quantity_ordered
FROM order_details AS od
JOIN pizzas AS p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types AS pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.pizza_type_id, pt.name, pt.category
ORDER BY total_quantity_ordered DESC
LIMIT 5;


-- Q6. What is the total quantity ordered for each pizza category?
SELECT pt.category,
       SUM(od.quantity) AS total_quantity_ordered
FROM order_details AS od
JOIN pizzas AS p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types AS pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_quantity_ordered DESC;


-- Q7. How are orders distributed by hour of the day?
SELECT HOUR(order_time) AS order_hour,
       COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY HOUR(order_time)
ORDER BY order_hour;


-- Q8. What is the category-wise distribution of available pizza types?
SELECT category,
       COUNT(DISTINCT pizza_type_id) AS number_of_pizza_types
FROM pizza_types
GROUP BY category
ORDER BY number_of_pizza_types DESC;


-- Q9. What is the average number of pizzas ordered per day?
WITH daily_pizza_sales AS (
    SELECT o.order_date,
           SUM(od.quantity) AS pizzas_ordered
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    GROUP BY o.order_date
)
SELECT ROUND(AVG(pizzas_ordered), 2) AS average_pizzas_per_day
FROM daily_pizza_sales;


-- Q10. What are the top 3 most ordered pizza types based on revenue?
SELECT pt.name AS pizza_name,
       ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details AS od
JOIN pizzas AS p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types AS pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.pizza_type_id, pt.name
ORDER BY total_revenue DESC
LIMIT 3;


-- Q11. What percentage of total revenue does each pizza category contribute?
SELECT pt.category,
       ROUND(SUM(od.quantity * p.price), 2) AS category_revenue,
       ROUND(
           100 * SUM(od.quantity * p.price)
           / SUM(SUM(od.quantity * p.price)) OVER (),
           2
       ) AS revenue_percentage
FROM order_details AS od
JOIN pizzas AS p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types AS pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue_percentage DESC;


-- Q12. What is the cumulative revenue generated over time?
WITH daily_revenue AS (
    SELECT o.order_date,
           SUM(od.quantity * p.price) AS revenue
    FROM orders AS o
    JOIN order_details AS od
        ON o.order_id = od.order_id
    JOIN pizzas AS p
        ON od.pizza_id = p.pizza_id
    GROUP BY o.order_date
)
SELECT order_date,
       ROUND(revenue, 2) AS daily_revenue,
       ROUND(
           SUM(revenue) OVER (
               ORDER BY order_date
               ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
           ),
           2
       ) AS cumulative_revenue
FROM daily_revenue
ORDER BY order_date;


-- Q13. What are the top 3 pizzas in each category based on revenue?
WITH pizza_revenue AS (
    SELECT pt.category,
           pt.name AS pizza_name,
           SUM(od.quantity * p.price) AS revenue
    FROM order_details AS od
    JOIN pizzas AS p
        ON od.pizza_id = p.pizza_id
    JOIN pizza_types AS pt
        ON p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category, pt.pizza_type_id, pt.name
),
ranked_pizzas AS (
    SELECT category,
           pizza_name,
           revenue,
           DENSE_RANK() OVER (
               PARTITION BY category
               ORDER BY revenue DESC
           ) AS revenue_rank
    FROM pizza_revenue
)
SELECT category,
       pizza_name,
       ROUND(revenue, 2) AS total_revenue,
       revenue_rank
FROM ranked_pizzas
WHERE revenue_rank <= 3
ORDER BY category, revenue_rank, pizza_name;
