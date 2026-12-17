Monthly metrics: orders, revenue, number of days with sales, average daily revenue and
the change in average daily revenue versus the previous month (%). Helps to spot seasonality and drops.

Output columns:
- month_start         - first day of the month
- month_num           - month number
- month_name          - abbreviated month name
- days_with_sales     - number of days with sales in the month
- orders              - number of unique orders per month
- revenue             - monthly revenue, $
- avg_daily_revenue   - average daily revenue: revenue / days_with_sales, $
- avg_orders_per_day  - average number of orders per day
- mom_change_pct      - change in average daily revenue versus the previous month, %


WITH sales AS (
  SELECT
    o.order_id,
    o.date,
    EXTRACT(MONTH FROM o.date) AS month_num,
    FORMAT_DATE('%b', o.date) AS month_name,
    od.quantity * p.price AS revenue
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders` AS o ON od.order_id = o.order_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas` AS p ON od.pizza_id = p.pizza_id
),
monthly AS (
  SELECT
    DATE_TRUNC(date, MONTH)    AS month_start,
    month_num,
    month_name,
    COUNT(DISTINCT date)       AS days_with_sales,
    COUNT(DISTINCT order_id)   AS orders,
    SUM(revenue)               AS revenue
  FROM sales
  GROUP BY month_start, month_num, month_name
),
monthly_avg AS (
  SELECT
    *,
    revenue / days_with_sales  AS avg_daily_revenue_raw
  FROM monthly
)
SELECT
  month_start,
  month_num,
  month_name,
  days_with_sales,
  orders,
  ROUND(revenue, 2)                                   AS revenue,
  ROUND(avg_daily_revenue_raw, 2)                     AS avg_daily_revenue,
  ROUND(orders / days_with_sales, 1)                  AS avg_orders_per_day,
  ROUND(100 * SAFE_DIVIDE(
          avg_daily_revenue_raw - LAG(avg_daily_revenue_raw) OVER (ORDER BY month_start),
          LAG(avg_daily_revenue_raw) OVER (ORDER BY month_start)), 1) AS mom_change_pct
FROM monthly_avg
ORDER BY month_start;
