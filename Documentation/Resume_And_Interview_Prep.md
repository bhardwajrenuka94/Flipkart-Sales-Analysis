# Resume, LinkedIn & Interview Preparation Kit

## 1. Resume Project Description
**Flipkart E-Commerce Sales Analysis | Excel, SQL Server (T-SQL), Power BI**
End-to-end commercial analytics project examining 20,000 Flipkart product order records (₹20.43 Cr revenue, 5.08M units across 33 categories and 6 Indian metros) using Excel data auditing, star-schema T-SQL modeling, and a 6-page interactive Power BI dashboard.

## 2. Resume Bullet Points (ATS-Optimized)
- Audited and cleaned 20,000 Flipkart e-commerce order records in Excel and SQL Server, resolving 7,538 noisy brand/attribute entries, standardizing ISO dates for a 365-day star schema, and isolating 18,151 unrated zero-coded SKUs to prevent a 90% category rating distortion.
- Engineered 7 modular T-SQL scripts utilizing CTEs, window functions (LAG, DENSE_RANK, running totals), and referential integrity checks to evaluate ₹20.43 Cr in gross revenue across 33 categories and 6 metro cities.
- Designed a 6-page Power BI reporting suite with 14 DAX measures and time-intelligence logic, uncovering that 50%+ markdowns drive 64.5% of revenue (₹13.18 Cr) without lifting per-order unit velocity (~252–259 units/order) and identifying 4.5★+ unpromoted SKU opportunities.

## 3. LinkedIn Project Description
Excited to share my end-to-end Data Analyst portfolio project: **Flipkart E-Commerce Sales Analysis (Excel, SQL & Power BI)**!
I audited 20,000 product-level order rows (₹20.43 Cr revenue across 33 categories and 6 Indian metros), built a star-schema SQL Server pipeline with 7 modular query scripts, and developed a 6-page interactive dashboard. Key highlight: catching a critical data-quality trap where 90.76% of products were coded `0.0` ("Not Yet Rated") and 1,674 rows contained apparel color/fit words (`Regular`, `Slim`, `Black`) inside the brand column. Check out the full code, SQL scripts, Excel audit workbooks, and dashboard visuals on GitHub!

## 4. GitHub Repository Description
End-to-end Data Analyst portfolio project analyzing 20,000 Flipkart e-commerce order records (₹20.43 Cr revenue) using Excel data cleaning, Star-Schema T-SQL queries, DAX measures, and a 6-page interactive BI dashboard.

## 5. Top 30 Interview Questions & Answers (Project-Specific)
1. **Q: Walk me through this project end-to-end.**
   A: I took a 20,000-row Flipkart product order dataset and a 365-day date dimension, audited and cleaned them in Excel (fixing brand noise, ISO dates, and unrated zeros), loaded them into a Star-Schema SQL Server database (`fact_flipkart_sales` + `dim_date`), answered 15 business questions with SQL window functions and CTEs, and built a 6-page BI dashboard with DAX measures.
2. **Q: What was the biggest data quality bug you caught?**
   A: 90.76% of rows (18,151 SKUs) had `product_rating_clean = 0`. Filtering `WHERE product_rating_clean > 0` at the query level silently dropped ₹18.61 Cr of revenue (making Clothing look like ₹80L instead of ₹7.05 Cr). I fixed it by keeping all rows in `SUM(revenue)` and isolating `> 0` inside `AVG(CASE WHEN ...)`.
3. **Q: How did you clean the `brand` column?**
   A: Beyond 3 nulls and 5,861 `"Unknown"` entries, 1,674 rows had apparel colors/fits (`Regular`, `Slim`, `Black`, `White`, `Pink`, `Red`) as brands. I mapped them to `"Unknown"` so genuine brands (`Allure Auto` at ₹81.72L, `TheLostPuppy` at ₹36.99L) ranked accurately.
4. **Q: Why did 2,365 rows have `revenue = 0`?**
   A: All 2,365 rows had `discount_pct = 0` (`retail_price = discounted_price`). Rather than fabricating numbers, I preserved the raw values and added a `revenue_flag` column for full transparency.
5. **Q: What happens when a user asks for metrics whose columns aren't in the dataset (like payment method or return rate)?**
   A: A reliable analyst never fabricates columns. I documented `payment_method`, `order_status`, `customer_id`, and `cost_price` in a Schema Gap Audit and analyzed the closest supported commercial dimensions.
6. **Q: Why use a Star Schema instead of one flat table in Power BI?**
   A: Connecting `dim_date[Date]` (`1`) to `fact_flipkart_sales[order_date]` (`*`) enables native DAX time intelligence (`DATEADD`, `TOTALYTD`), prevents broken weekday/month sorting, and keeps the model scalable.
7. **Q: How do you prevent weekday names from sorting alphabetically (`Friday, Monday, Saturday`)?**
   A: By sorting `Weekday` by `WeekdayNum` (`1` = Monday through `7` = Sunday) in Power BI's Sort-by-Column settings.
8. **Q: Why is `AVERAGE(discount_pct)` used instead of `SUM(discount_pct)` on a product scatter plot?**
   A: Summing percentages across multiple order rows of the same SKU produces meaningless values >1,000% that merely reflect row count; averaging keeps discount depth bounded between 0% and 100%.
9. **Q: Which categories drive the most revenue?**
   A: Clothing (`₹7.05 Cr`, `34.5%`) and Jewellery (`₹3.64 Cr`, `17.8%`) together generate `52.3%` (`₹10.69 Cr`) of total revenue.
10. **Q: Do deeper discounts increase per-order unit sales in this dataset?**
    A: No—while the `50%+` discount tier generates `₹13.18 Cr` (`64.5%` of revenue) due to having `8,383` orders, average units per order stays flat (`251.5–259.3` units) across all discount tiers.
11. **Q: Which price band performs best?**
    A: Mid (`₹500–₹1,499`: `₹10.85 Cr`, `53.1%`) and Premium (`₹1,500–₹4,999`: `₹6.43 Cr`, `31.5%`) together drive `84.6%` of sales.
12. **Q: How did you calculate Month-over-Month (MoM) growth in SQL?**
    A: Using a CTE to aggregate monthly revenue and `LAG(monthly_revenue) OVER (ORDER BY month_num)` with `NULLIF(..., 0)` to avoid division-by-zero errors.
13. **Q: How do you rank top products within each category in SQL?**
    A: Using `DENSE_RANK() OVER (PARTITION BY Category ORDER BY SUM(revenue) DESC)` inside a CTE and filtering `WHERE category_rank <= 3`.
14. **Q: Difference between `RANK()`, `DENSE_RANK()`, and `ROW_NUMBER()`?**
    A: `ROW_NUMBER()` assigns unique sequential integers; `RANK()` leaves gaps after ties (`1, 1, 3`); `DENSE_RANK()` leaves no gaps after ties (`1, 1, 2`).
15. **Q: Difference between `DIVIDE(a, b, 0)` and `a / b` in DAX?**
    A: `DIVIDE()` safely handles zero or `BLANK()` denominators without throwing `#DIV/0!` errors and executes faster in the formula engine.
16. **Q: What is the difference between `COUNT`, `COUNTA`, and `COUNTROWS` in DAX?**
    A: `COUNT` counts numeric values in a column, `COUNTA` counts non-blank values of any type, and `COUNTROWS` counts table rows directly (preferred for order counts).
17. **Q: How does `CALCULATE()` work in DAX?**
    A: It modifies the filter context under which an expression is evaluated—for example, `CALCULATE(AVERAGE(rating), rating > 0)` isolates rated products.
18. **Q: Why use `ALL(fact_flipkart_sales[Category])` in `Category Contribution %`?**
    A: `ALL()` removes the active visual filter on `Category` so the denominator returns grand total revenue across all categories.
19. **Q: Which month had the highest revenue and what was its MoM growth?**
    A: November 2023 peaked at `₹2.36 Cr` (`+2.04%` MoM over October's `₹2.31 Cr`), followed by a `-6.01%` dip in December (`₹2.22 Cr`).
20. **Q: How did you validate referential integrity in SQL?**
    A: By running a `LEFT JOIN` from `fact_flipkart_sales` to `dim_date` on `order_date = full_date` and confirming `WHERE d.full_date IS NULL` returned `0` orphan rows.
21. **Q: What Excel functions did you use in `cleaned_sales_data.xlsx`?**
    A: `TRIM`, `CLEAN`, `IF`, `IFERROR`, `XLOOKUP`, `SUMIFS`, `COUNTIFS`, `AVERAGE`, and dynamic formulas driving native Excel Bar and Line charts.
22. **Q: Why keep raw data on a separate tab (`Raw_Data_Backup`)?**
    A: Auditability and reproducibility—stakeholders or auditors can always trace every transformed value back to its untouched source record.
23. **Q: How did you handle missing `discounted_price` values?**
    A: Using `retail_price * (1 - discount_pct / 100)`, verified against the catalog's exact pricing formula (`±0.1%` rounding tolerance).
24. **Q: Why avoid gaps in SQL `CASE WHEN` rating intervals?**
    A: Writing `BETWEEN 3 AND 3.9` and `BETWEEN 4 AND 4.4` drops values like `3.95` into `NULL`. Using continuous `< 3.0`, `< 4.0`, `< 4.5`, `ELSE` guarantees 100% coverage.
25. **Q: Which region generated the most revenue and why?**
    A: South India (`₹10.10 Cr`, `49.45%`) because it spans three metro hubs (`Bengaluru`, `Chennai`, `Hyderabad`), though per-city revenue is uniform across all six cities (`₹3.33 Cr – ₹3.46 Cr`).
26. **Q: What are "Hidden Gems" in your product analysis?**
    A: Products rated `4.5★–5.0★` that have high customer satisfaction but moderate total revenue (`₹45K–₹72K`), representing strong candidates for homepage promotion.
27. **Q: Why is Year-over-Year (YoY) growth excluded here?**
    A: The dataset spans 9 months of a single calendar year (`April–December 2023`), so no prior-year 2022 period exists for comparison.
28. **Q: How would you optimize slow SQL queries on a 10M-row version of this table?**
    A: Add non-clustered composite indexes on `(order_date, Category, city)`, pre-aggregate monthly summary views, and avoid functions on indexed columns inside `WHERE` clauses (SARGability).
29. **Q: What business recommendation has the highest ROI here?**
    A: Launching automated post-delivery review requests for the `90.76%` unrated catalog (`₹18.61 Cr` revenue share) and testing slightly tighter discount caps (`35–45%`) on top Mid/Premium SKUs.
30. **Q: How should you present this project in a 2-minute interview pitch?**
    A: Structure it as **Context → Data Trap Caught → Pipeline Built → Key Business Insight → Actionable Recommendation** (see `README.md` Section 16).
