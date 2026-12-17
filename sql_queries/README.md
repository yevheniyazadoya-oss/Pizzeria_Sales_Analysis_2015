# Pizza Sales Analysis: SQL Queries

BigQuery (GoogleSQL) queries analysing one year (2015) of sales at a single pizzeria.

## Data

Source: [Maven Analytics, Pizza Place Sales](https://mavenanalytics.io/data-playground/pizza-place-sales).

| Table | Contents | Rows |
|---|---|---|
| `orders` | order date and time | 21,350 |
| `order_details` | pizzas and quantities in each order | 48,620 |
| `pizzas` | pizza sizes and prices | 96 |
| `pizza_types` | names, categories, ingredients | 32 |

## Queries

| File | What it answers |
|---|---|
| `00_sales_enriched.sql` | Full dataset: all four tables joined, one row per order item |
| `01_kpi_overview.sql` | Key metrics for the whole year |
| `02_daily.sql` | Orders, pizzas, revenue and average order value by day |
| `03_by_weekday.sql` | How days of the week differ |
| `04_by_hour.sql` | Which hours are busiest |
| `05_weekday_hour.sql` | Average orders by day of week and hour (heatmap data) |
| `06_by_month.sql` | Monthly trends and month-over-month change |
| `07_by_category.sql` | Revenue and share by pizza category |
| `08_category_size.sql` | Sales by category and size |
| `09_top15_pizzas.sql` | Top 15 menu items by revenue |
| `10_cumulative_revenue.sql` | Cumulative revenue and 7-day moving average |

## How to Run

Each query is self-contained: no views or previous steps are required.

1. Load the four source CSV files into a BigQuery dataset, using the table names above.
2. In each query, replace `pizza-sales-analysis-513708.pizza_sales_analysis` with your own `project.dataset`.
3. Paste the query into the BigQuery console and run it.

The original tables are in a temporary dataset that is available until 3 January 2027.

## SQL Techniques Used

Joins, common table expressions, aggregations, window functions (`SUM OVER`, `AVG OVER`, `LAG`), date and time functions.

## Limitations

The data covers one year only and has no information on costs, drinks, delivery or discounts. Revenue is not profit.
