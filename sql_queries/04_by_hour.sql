Number of orders and revenue by hour of day, average order value, average number of orders per day
and each hour's share of all orders. The hour is taken from the order time (12:59 → 12).

Output columns:
- hour                - hour of day (0–23), taken from the order time
- orders              - number of unique orders in this hour for the whole period
- revenue             - total revenue for this hour, $
- avg_order_value     - average order value: revenue / number of orders, $
- avg_orders_per_day  - average number of orders in this hour per day
- orders_share_pct    - this hour's share of all orders, %


WITH sales AS (
  SELECT
    o.order_id,
    o.date,
    EXTRACT(HOUR FROM o.time) AS hour,
    od.quantity * p.price AS revenue
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders` AS o ON od.order_id = o.order_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas` AS p ON od.pizza_id = p.pizza_id
)
SELECT
  hour,
  COUNT(DISTINCT order_id)                                                   AS orders,
  ROUND(SUM(revenue), 2)                                                     AS revenue,
  ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2)                          AS avg_order_value,
  ROUND(COUNT(DISTINCT order_id)
        / (SELECT COUNT(DISTINCT date) FROM sales), 2)                       AS avg_orders_per_day,
  ROUND(100 * COUNT(DISTINCT order_id)
        / SUM(COUNT(DISTINCT order_id)) OVER (), 2)                          AS orders_share_pct
FROM sales
GROUP BY hour
ORDER BY hour;
