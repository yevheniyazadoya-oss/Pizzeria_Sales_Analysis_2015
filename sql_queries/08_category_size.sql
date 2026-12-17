Pizzas sold and revenue by category and size (S, M, L, XL, XXL) in long format,

Output columns:
- category                      - pizza category
- size                          - pizza size (S, M, L, XL, XXL)
- size_order                    - size sort order: 1 = S ... 5 = XXL
- pizzas                        - number of pizzas sold
- revenue                       - revenue, $
- pizzas_share_in_category_pct  - size share of pizzas sold within its category, %


WITH sales AS (
  SELECT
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
  category,
  size,
  CASE size WHEN 'S' THEN 1 WHEN 'M' THEN 2 WHEN 'L' THEN 3
            WHEN 'XL' THEN 4 WHEN 'XXL' THEN 5 END          AS size_order,
  SUM(quantity)                                             AS pizzas,
  ROUND(SUM(revenue), 2)                                    AS revenue,
  ROUND(100 * SUM(quantity)
        / SUM(SUM(quantity)) OVER (PARTITION BY category), 1) AS pizzas_share_in_category_pct
FROM sales
GROUP BY category, size
ORDER BY category, size_order;
