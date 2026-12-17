Daily metrics: number of orders and pizzas, revenue, and average order value.

Output columns:
- date             - date
- orders           - number of unique orders per day
- pizzas           - number of pizzas sold per day (sum of quantity)
- revenue          - revenue from orders, $
- avg_order_value  - average order value per day: revenue / number of orders, $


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
  date,
  COUNT(DISTINCT order_id)                           AS orders,
  SUM(quantity)                                      AS pizzas,
  ROUND(SUM(revenue), 2)                             AS revenue,
  ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2)  AS avg_order_value
FROM sales
GROUP BY date
ORDER BY date;
