# Data

Source: [Maven Analytics, Pizza Place Sales](https://mavenanalytics.io/data-playground/pizza-place-sales), sales of one pizzeria in 2015.

| File | Contents | Rows |
|---|---|---|
| [`orders.csv`](orders.csv) | Order date and time | 21,350 |
| [`order_details.csv`](order_details.csv) | Pizzas and quantities in each order | 48,620 |
| [`pizzas.csv`](pizzas.csv) | Sizes and prices | 96 |
| [`pizza_types.csv`](pizza_types.csv) | Names, categories, ingredients | 32 |
| [`pizza_sales.csv`](pizza_sales.csv) | **Joined dataset used by the notebooks** | 48,620 |

`pizza_sales.csv` is the result of [`00_sales_enriched.sql`](../sql_queries/00_sales_enriched.sql). Its columns:

`order_id`, `date`, `time`, `pizza_id`, `category`, `pizza_type_id`, `name`, `size`, `ingredients`, `quantity`, `price`, `revenue` (`quantity × price`, $).
