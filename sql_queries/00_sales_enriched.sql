Full sales dataset that joins all four tables: order_details, orders, pizzas, pizza_types.
One row = one pizza item within an order.

How the tables are joined:
- order_details → orders       on order_id
- order_details → pizzas       on pizza_id
- pizzas        → pizza_types  on pizza_type_id

Output columns:
- order_id       - order number
- date           - order date
- time           - order time
- pizza_id       - item code (pizza + size)
- category       - pizza category (Classic, Chicken, Supreme, Veggie)
- pizza_type_id  - pizza type code without size
- name           - pizza name
- size           - pizza size (S, M, L, XL, XXL)
- ingredients    - ingredients
- quantity       - number of pizzas in the item
- price          - price of one pizza, $
- revenue        - revenue: quantity × price, $


SELECT
    o.order_id,
    o.date,
    o.time,
    od.pizza_id,
    pt.category,
    pt.pizza_type_id,
    pt.name,
    p.size,
    pt.ingredients,
    od.quantity,
    p.price,
    od.quantity * p.price AS revenue
FROM `pizza-sales-analysis-513708.pizza_sales_analysis.order_details` AS od
JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.orders`        AS o
    ON od.order_id = o.order_id
JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizzas`        AS p
    ON od.pizza_id = p.pizza_id
JOIN `pizza-sales-analysis-513708.pizza_sales_analysis.pizza_types`   AS pt
    ON p.pizza_type_id = pt.pizza_type_id
ORDER BY o.date, o.time, o.order_id, od.pizza_id;
