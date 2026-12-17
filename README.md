# Pizzeria Sales Analysis, 2015

What customers buy, when they buy it and how much they spend: an analysis to support decisions on the menu, promotions and staff planning.

[![Open in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/yevheniyazadoya-oss/Pizzeria_Sales_Analysis_2015/blob/main/notebooks/Pizzeria_Sales_Analysis.ipynb)

![Pizzeria sales dashboard](images/dashboard_for_README.png)

## Repository Structure

| Folder | Contents |
|---|---|
| [notebooks](notebooks/) | [Main analysis](notebooks/Pizzeria_Sales_Analysis.ipynb) (start here) and [dashboard code](notebooks/Dashboard_for_README.ipynb) |
| [sql_queries](sql_queries/) | 11 BigQuery queries |
| [query_results](query_results/) | Screenshots of the query results |
| [images](images/) | Dashboard and analysis charts |
| [data](data/) | Source tables and the joined dataset |

## Data

**Source:** [Maven Analytics, Pizza Place Sales](https://mavenanalytics.io/data-playground/pizza-place-sales). One pizzeria, 1 January to 31 December 2015.

Four tables (`orders`, `order_details`, `pizzas`, `pizza_types`) are joined into 48,620 rows, one per pizza item within an order.

| Revenue | Orders | Pizzas sold | Average order | Median order |
|---|---|---|---|---|
| $817,860 | 21,350 | 49,574 | $38.31 | $32.50 |

## Methods

- **Revenue** is `quantity × price`; **order value** is the revenue summed per `order_id`.
- **Data checks:** missing values, zeros, duplicates and dates without sales.
- **Analysis:** aggregations, shares, quantiles and distributions.
- **Daily averages** use days with sales only.
- **Weekends vs weekdays:** two-sample Z-test, α = 0.05.

## Business Questions and Answers

| # | Question | Short answer |
|---|---|---|
| 3.1 | Which pizza categories generated the most revenue? | Classic (26.9%), then Supreme (25.5%), Chicken (24.0%) and Veggie (23.7%). No category dominates. |
| 3.2 | Which pizza sizes are most in demand in each category? | L in Chicken, Supreme and Veggie; S in Classic. Overall, L gives 38% of pizzas and 46% of revenue. |
| 3.3 | Which pizzas generated the most revenue over the period? | `thai_ckn_l`, `five_cheese_l`, `four_cheese_l`. Chicken holds 6 of the top 15 places. |
| 3.4 | Is there seasonality or any spikes in average daily sales by month? | Variation is mild: about $2,150–2,370 a day. October is the highest, December the lowest. |
| 3.5 | How are order values distributed, and is there a “tail” of expensive orders? | Right-skewed. Orders over $100 are 2.7% of orders but 12.3% of revenue. |
| 3.6 | Does the day of the week affect average daily revenue? | Yes: Friday is the strongest day, Sunday the weakest. |
| 3.7 | Does the distribution of order values differ by day of the week? | Not noticeably: the median is $31–33 on every day. |
| 3.8 | How are orders distributed by hour of the day, and are there spikes? | Two peaks, 12:00–13:59 and 17:00–18:59, with a lull at 14:00–15:59. |
| 3.9 | Does the number of orders depend on both the day of the week and the hour? | Yes: the lunch peak is much stronger on weekdays; Friday and Saturday evenings stay busy longer. |
| 3.10 | Is the difference in average revenue per order line between weekends and weekdays statistically significant? | Formally yes (p = 0.047), but only −$0.09. Lines within an order are not independent, so treat it as inconclusive. |

## Conclusions

- Revenue is balanced across categories, and size L is its main source.
- Demand changes far more by hour and day of week than by month.
- Most orders are small, while a few large ones bring a noticeable share of revenue.
- 5 of the 96 menu items were never sold.

## Recommendations

| Action | Reason | Metric to track |
|---|---|---|
| Offer an upgrade from M to L | L brings the most revenue | Share of L, average order |
| Add drink or snack combos | Half of orders are up to $32.50 | Average order |
| Plan staff and prep around the peaks | Orders concentrate at lunch and in the evening | Preparation time |
| Test a 14:00–16:00 offer | Lull between the peaks | Orders and revenue in these hours |
| Create group sets for large orders | Orders over $100 give 12.3% of revenue | Number of such orders |
| Review XXL and unsold items | Very low or no demand | Sales per item |

These are hypotheses to test: the data has no costs, so the effect on profit is unknown.

## Tools

Google BigQuery (SQL), Python (pandas, NumPy, Matplotlib, Seaborn, SciPy, statsmodels), Google Colab.

## How to Run

1. Click **Open in Colab** above.
2. Set `USE_BIGQUERY = False` if you have no access to the BigQuery project.
3. Select **Run all**. The CSV file is read directly from this repository.

## Limitations

One year of one pizzeria; no data on costs, drinks, delivery or discounts. Revenue is not profit.
