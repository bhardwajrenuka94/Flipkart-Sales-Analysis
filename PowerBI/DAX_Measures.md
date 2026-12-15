# Power BI DAX Measures Library (`_Measures` Table)

All measures below are verified against the exact schema of `fact_flipkart_sales` and `dim_date`.

## 1. Core Commercial KPIs
```dax
Total Revenue = SUM(fact_flipkart_sales[revenue])

Total Orders = COUNTROWS(fact_flipkart_sales)

Total Quantity Sold = SUM(fact_flipkart_sales[units_sold])

Average Order Value = DIVIDE([Total Revenue], [Total Orders], 0)

Average Discount % = AVERAGE(fact_flipkart_sales[discount_pct]) / 100

Total Products = DISTINCTCOUNT(fact_flipkart_sales[product_name])

Total Active Brands =
CALCULATE(
    DISTINCTCOUNT(fact_flipkart_sales[brand]),
    fact_flipkart_sales[brand] <> "Unknown"
)
```

## 2. Time-Intelligence Measures (Star Schema via `dim_date`)
```dax
Current Month Sales = [Total Revenue]

Previous Month Sales =
CALCULATE(
    [Total Revenue],
    DATEADD(dim_date[Date], -1, MONTH)
)

Sales Growth % =
DIVIDE(
    [Current Month Sales] - [Previous Month Sales],
    [Previous Month Sales],
    BLANK()
)

Cumulative YTD Revenue =
TOTALYTD([Total Revenue], dim_date[Date])
```

## 3. Share, Mix & Quality Measures
```dax
Category Contribution % =
DIVIDE(
    [Total Revenue],
    CALCULATE([Total Revenue], ALL(fact_flipkart_sales[Category])),
    0
)

Regional Contribution % =
DIVIDE(
    [Total Revenue],
    CALCULATE([Total Revenue], ALL(fact_flipkart_sales[region], fact_flipkart_sales[state], fact_flipkart_sales[city])),
    0
)

Avg Rating (Rated Only) =
CALCULATE(
    AVERAGE(fact_flipkart_sales[product_rating_clean]),
    fact_flipkart_sales[product_rating_clean] > 0
)

Rated SKU Share % =
DIVIDE(
    CALCULATE([Total Orders], fact_flipkart_sales[Rating_Status] = "Rated"),
    [Total Orders],
    0
)
```

## 4. Schema Support Audit (Unsupported Requested Measures)
Per strict data integrity rules, the following measures are **excluded** because their underlying columns do not exist in the uploaded CSV files:
- **Total Customers:** Absent (`customer_id` / `customer_name` not in source CSVs).
- **Return Rate & Cancellation Rate:** Absent (`order_status` not in source CSVs).
- **Total Profit & Profit Margin:** Absent (`cost_price` / `cogs` not in source CSVs).
- **Year-over-Year (YoY) Growth:** Single-year horizon (`Apr–Dec 2023`); no 2022 baseline exists.
