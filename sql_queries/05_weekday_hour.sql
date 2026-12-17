Average number of orders per day for each "day of week × hour" combination.

Output columns:
- weekday_num         - day of week number, where 1 = Monday
- weekday_name        - abbreviated day name
- hour                - hour of day (0–23)
- orders              - number of orders for the whole period
- days_with_sales     - number of days with sales for the weekday
- avg_orders_per_day  - average number of orders per day in the given hour: orders / days_with_sales


WITH sales AS (
  SELECT
    order_id,
    date,
    MOD(EXTRACT(DAYOFWEEK FROM date) + 5, 7) + 1  AS weekday_num,
    FORMAT_DATE('%a', date)                       AS weekday_name,
    EXTRACT(HOUR FROM time)                       AS hour
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.orders`
),
days_per_weekday AS (
  SELECT
    weekday_num,
    COUNT(DISTINCT date) AS days_with_sales
  FROM sales
  GROUP BY weekday_num
),
cells AS (
  SELECT
    weekday_num,
    weekday_name,
    hour,
    COUNT(DISTINCT order_id) AS orders
  FROM sales
  GROUP BY weekday_num, weekday_name, hour
)
SELECT
  c.weekday_num,
  c.weekday_name,
  c.hour,
  c.orders,
  d.days_with_sales,
  ROUND(c.orders / d.days_with_sales, 1) AS avg_orders_per_day
FROM cells AS c
JOIN days_per_weekday AS d ON c.weekday_num = d.weekday_num
ORDER BY c.weekday_num, c.hour;
