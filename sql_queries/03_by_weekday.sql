Totals and averages by day of week (Mon–Sun): orders, revenue, average number of orders,
average daily revenue and average order value.

Output columns:
- weekday_num          - day of week number, where 1 = Monday
- weekday_name         - abbreviated day name
- days_with_sales      - number of days with sales for this weekday in 2015
- orders               - total number of unique orders for the whole period
- revenue              - total revenue for the whole year, $
- avg_orders_per_day   - average number of orders per day with sales: orders / days_with_sales
- avg_revenue_per_day  - average revenue per day with sales: revenue / days_with_sales, $
- avg_order_value      - average order value: revenue / number of orders, $


WITH sales AS (
  SELECT
    o.order_id,
    o.date,
    MOD(EXTRACT(DAYOFWEEK FROM o.date) + 5, 7) + 1 AS weekday_num,
    FORMAT_DATE('%a', o.date) AS weekday_name,
    od.quantity * p.price AS revenue
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders` AS o ON od.order_id = o.order_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas` AS p ON od.pizza_id = p.pizza_id
)
SELECT
  weekday_num,
  weekday_name,
  COUNT(DISTINCT date)                                        AS days_with_sales,
  COUNT(DISTINCT order_id)                                    AS orders,
  ROUND(SUM(revenue), 2)                                      AS revenue,
  ROUND(COUNT(DISTINCT order_id) / COUNT(DISTINCT date), 1)   AS avg_orders_per_day,
  ROUND(SUM(revenue) / COUNT(DISTINCT date), 2)               AS avg_revenue_per_day,
  ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2)           AS avg_order_value
FROM sales
GROUP BY weekday_num, weekday_name
ORDER BY weekday_num;
