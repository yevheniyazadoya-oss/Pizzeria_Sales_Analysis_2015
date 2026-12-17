Daily revenue, cumulative revenue over the year, and 7-day moving average.

Output columns:
- date                   - date
- revenue                - daily revenue, $
- cumulative_revenue     - cumulative revenue from the start of the year up to and including this day, $
- revenue_7d_moving_avg  - moving average of revenue over the last 7 days with sales (including the current one), $


WITH sales AS (
  SELECT
    o.date,
    od.quantity * p.price AS revenue
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders` AS o ON od.order_id = o.order_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas` AS p ON od.pizza_id = p.pizza_id
),
daily AS (
  SELECT date, SUM(revenue) AS revenue
  FROM sales
  GROUP BY date
)
SELECT
  date,
  ROUND(revenue, 2)                                  AS revenue,
  ROUND(SUM(revenue) OVER (ORDER BY date), 2)        AS cumulative_revenue,
  ROUND(AVG(revenue) OVER (ORDER BY date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS revenue_7d_moving_avg
FROM daily
ORDER BY date;
