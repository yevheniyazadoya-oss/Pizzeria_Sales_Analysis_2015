Top 15 menu items (pizza + size) by revenue: orders, pizzas, item revenue, and revenue per order
containing the item.

Output columns:
- pizza_id                 - item code (pizza + size)
- pizza_name               - pizza name
- category                 - pizza category
- size                     - pizza size
- orders                   - number of unique orders containing this item
- pizzas                   - number of pizzas of this item sold
- revenue                  - item revenue, $
- revenue_per_pizza_order  - revenue per order containing this item, $


WITH sales AS (
  SELECT
    o.order_id,
    od.pizza_id,
    pt.name AS pizza_name,
    pt.category,
    p.size,
    od.quantity,
    od.quantity * p.price AS revenue
  FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders` AS o ON od.order_id = o.order_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas` AS p ON od.pizza_id = p.pizza_id
  JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizza_types` AS pt ON p.pizza_type_id = pt.pizza_type_id
)
SELECT
  pizza_id,
  pizza_name,
  category,
  size,
  COUNT(DISTINCT order_id)                           AS orders,
  SUM(quantity)                                      AS pizzas,
  ROUND(SUM(revenue), 2)                             AS revenue,
  ROUND(SUM(revenue) / COUNT(DISTINCT order_id), 2)  AS revenue_per_pizza_order
FROM sales
GROUP BY pizza_id, pizza_name, category, size
ORDER BY revenue DESC
LIMIT 15;
