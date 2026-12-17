Key metrics for the whole period: number of orders and pizzas, revenue, average order value,
average number of pizzas per order, average number of orders and revenue per day.

Output columns:
- total_orders          - total number of unique orders
- total_rows            - total number of rows in the dataset (order + pizza item)
- total_pizzas          - total number of pizzas sold (sum of quantity)
- total_revenue         - total revenue for the whole period, $
- days_with_sales       - number of days with sales
- avg_order_value       - average order value: revenue / number of orders, $
- avg_pizzas_per_order  - average number of pizzas per order
- avg_orders_per_day    - average number of orders per day (among days with sales)
- avg_revenue_per_day   - average revenue per day (among days with sales), $


WITH sales AS (
  SELECT
    o.order_id,
    o.date,
    od.quantity,
    od.quantity * p.price AS revenue
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders` AS o ON od.order_id = o.order_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas` AS p ON od.pizza_id = p.pizza_id
)
SELECT
  COUNT(DISTINCT order_id)                                          AS total_orders,
  COUNT(order_id)                                                   AS total_rows,
  SUM(quantity)                                                     AS total_pizzas,
  ROUND(SUM(revenue), 2)                                            AS total_revenue,
  COUNT(DISTINCT date)                                              AS days_with_sales,
  ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2)                 AS avg_order_value,
  ROUND(SUM(quantity) / COUNT(DISTINCT order_id), 2)                AS avg_pizzas_per_order,
  ROUND(COUNT(DISTINCT order_id) / COUNT(DISTINCT date), 1)         AS avg_orders_per_day,
  ROUND(SUM(revenue) / COUNT(DISTINCT date), 2)                     AS avg_revenue_per_day
FROM sales;
