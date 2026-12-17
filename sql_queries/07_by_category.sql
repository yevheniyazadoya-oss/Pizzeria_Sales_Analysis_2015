Revenue, orders, pizzas, and revenue share by pizza category (Classic, Chicken, Supreme, Veggie).

Output columns:
- category                    - pizza category (Classic, Chicken, Supreme, Veggie)
- orders                      - number of unique orders containing this category
- pizzas                      - number of pizzas sold
- revenue                     - category revenue, $
- revenue_per_category_order  - revenue per order containing this category, $
- revenue_share_pct           - category share of total revenue, %


WITH sales AS (
  SELECT
    o.order_id,
    pt.category,
    od.quantity,
    od.quantity * p.price AS revenue
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders` AS o ON od.order_id = o.order_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas` AS p ON od.pizza_id = p.pizza_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizza_types` AS pt ON p.pizza_type_id = pt.pizza_type_id
)
SELECT
  category,
  COUNT(DISTINCT order_id)                                   AS orders,
  SUM(quantity)                                              AS pizzas,
  ROUND(SUM(revenue), 2)                                     AS revenue,
  ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2)          AS revenue_per_category_order,
  ROUND(100 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2)   AS revenue_share_pct
FROM sales
GROUP BY category
ORDER BY revenue DESC;
