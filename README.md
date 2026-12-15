# 🛒 Flipkart Sales Analysis — Excel, SQL & Power BI

![Excel](https://img.shields.io/badge/Excel-Data%20Cleaning%20%26%20Audit-217346?style=flat-square&logo=microsoft-excel)
![SQL](https://img.shields.io/badge/SQL%20Server-Star%20Schema%20%26%20Window%20Functions-CC2927?style=flat-square&logo=microsoft-sql-server)
![Power BI](https://img.shields.io/badge/Power%20BI-DAX%20%26%206--Page%20BI%20Suite-F2C811?style=flat-square&logo=power-bi)
![Status](https://img.shields.io/badge/Portfolio-GitHub%20Ready-2874F0?style=flat-square)

---

## 📑 Table of Contents
1. [Project Title](#1-project-title)
2. [Project Overview](#2-project-overview)
3. [Business Problem](#3-business-problem)
4. [Project Objectives](#4-project-objectives)
5. [Tools and Technologies](#5-tools-and-technologies)
6. [Dataset Description](#6-dataset-description)
7. [Project Workflow](#7-project-workflow)
8. [Excel Data Cleaning](#8-excel-data-cleaning)
9. [SQL Analysis](#9-sql-analysis)
10. [Power BI Dashboard Details](#10-power-bi-dashboard-details)
11. [Important KPIs](#11-important-kpis)
12. [Business Insights](#12-business-insights)
13. [Dashboard Screenshots](#13-dashboard-screenshots)
14. [Project Folder Structure](#14-project-folder-structure)
15. [How to Run the Project](#15-how-to-run-the-project)
16. [Key Learnings](#16-key-learnings)
17. [Conclusion](#17-conclusion)

---

## 1. Project Title
**Flipkart Sales Analysis – End-to-End E-Commerce Analytics Portfolio (Excel, SQL & Power BI)**

## 2. Project Overview
An industry-standard, end-to-end Data Analyst project evaluating **20,000 Flipkart product-level order records** (`₹20.43 Crore` gross revenue, `5.08 Million` units sold) joined in a star schema to a **365-day calendar dimension** across **33 categories** and **6 Indian metro cities** (`April 2023 – December 2023`).

## 3. Business Problem
E-commerce category and growth teams need accurate answers on revenue concentration, promotional discount elasticity, price-band positioning, and regional demand—while eliminating silent catalog data traps (such as unrated `0.0` product scores and apparel color/fit tokens polluting brand fields) that skew executive KPIs.

## 4. Project Objectives
- Audit and clean raw CSV datasets in Excel while preserving an untouched raw backup.
- Design a normalized Star-Schema SQL Server database (`dim_date` + `fact_flipkart_sales`) with primary/foreign keys and 7 modular SQL scripts answering 15 business questions.
- Build a 6-page interactive Power BI / Web BI reporting suite backed by verified DAX measures and time-intelligence logic.
- Deliver executive-ready PDF/Markdown reports and interview preparation materials.

## 5. Tools and Technologies
- **Microsoft Excel:** Data cleaning (`TRIM`, `CLEAN`, `IF`, `IFERROR`, `XLOOKUP`), dynamic KPI modeling (`SUMIFS`, `COUNTIFS`, `AVERAGE`), conditional formatting, and native charts.
- **SQL Server (T-SQL):** Star-schema DDL, `CHECK` constraints, `BULK INSERT`, CTEs, window functions (`LAG`, `DENSE_RANK`, running totals), and referential validation.
- **Power BI & Web BI:** Star-schema data modeling, Power Query (M), DAX measures (`DATEADD`, `CALCULATE`, `DIVIDE`), 6 dashboard pages, and an interactive HTML5/Chart.js replica.

## 6. Dataset Description
- **Fact Dataset (`Dataset/cleaned_data/flipkart_cleaned.csv`):** `20,000` order rows, `22` columns (`order_id`, `product_name`, `brand`, `Category`, `city`, `state`, `region`, `order_date`, `month`, `quarter`, `weekday`, `weekday_num`, `retail_price`, `discounted_price`, `discount_pct`, `discount_band`, `price_band`, `units_sold`, `revenue`, `revenue_flag`, `product_rating_clean`, `Rating_Status`).
- **Date Dimension (`Dataset/cleaned_data/date_dimension_cleaned.csv`):** `365` daily calendar records (`2023-01-01` to `2023-12-31`).
- **Schema Transparency Audit:** Source CSVs do not include `customer_id`, `payment_method`, `order_status` (returns/cancellations), or `cost_price` (profit). Per strict data integrity rules, these fields are never fabricated and are documented in `Dataset/data_dictionary.xlsx`.

## 7. Project Workflow
`Raw CSV Inspection` → `Excel Cleaning & Quality Audit` → `Star-Schema SQL Database & 15 Business Queries` → `Power Query (M) & DAX Modeling` → `6-Page Dashboard Suite` → `Executive PDF Report`

## 8. Excel Data Cleaning
Full details in [`Excel/data_cleaning_documentation.md`](./Excel/data_cleaning_documentation.md) and [`Excel/data_quality_report.xlsx`](./Excel/data_quality_report.xlsx):
- Removed 5 empty trailing columns (`Unnamed: 15–19`) and engineered unique primary key `order_id` (`ORD-00001`–`ORD-20000`).
- Standardized `order_date` from `DD-MM-YYYY` to ISO `YYYY-MM-DD` (`0` orphan dates against `dim_date`).
- Standardized `7,538` missing or non-brand apparel descriptors (`Regular`, `Slim`, `Black`, `White`, `Pink`, `Red`, etc.) to `"Unknown"`.
- Isolated `18,151` unrated `0.0` scores via `Rating_Status` (`Rated` vs. `Not Rated`), yielding an accurate rated-only mean of **3.81★**.
- Flagged `2,365` zero-discount (`0%` off MRP) rows that carry `₹0` recorded revenue (`revenue_flag`).

## 9. SQL Analysis
Seven production T-SQL scripts in [`SQL/`](./SQL/):
- [`01_database_creation.sql`](./SQL/01_database_creation.sql) — Database initialization
- [`02_table_creation.sql`](./SQL/02_table_creation.sql) — Star-schema tables, PK/FK constraints, indexes & `BULK INSERT`
- [`03_data_validation.sql`](./SQL/03_data_validation.sql) — Row counts, orphan FK check, rating & zero-revenue audits
- [`04_basic_analysis.sql`](./SQL/04_basic_analysis.sql) — Headline KPIs & geographic summary
- [`05_intermediate_analysis.sql`](./SQL/05_intermediate_analysis.sql) — Category, discount band, price band, rating band & clean brand rankings
- [`06_advanced_analysis.sql`](./SQL/06_advanced_analysis.sql) — CTEs, `LAG()` MoM growth, running totals, `DENSE_RANK()` & weekday joins
- [`07_business_questions.sql`](./SQL/07_business_questions.sql) — Direct answers to all 15 Phase-4 business questions

## 10. Power BI Dashboard Details
> **Technical Note on `.pbix` Generation:** Binary `.pbix` files use a proprietary Microsoft Tabular archive format that cannot be generated programmatically from scratch in headless Linux environments. This repository includes the complete [`PowerQuery_M_Script.pq`](./PowerBI/PowerQuery_M_Script.pq), [`DAX_Measures.md`](./PowerBI/DAX_Measures.md), [`Data_Model.md`](./PowerBI/Data_Model.md), all **6 rendered dashboard pages** in [`PowerBI/Dashboard_Screenshots/`](./PowerBI/Dashboard_Screenshots/), and a browser-ready [`Interactive_6Page_Dashboard.html`](./PowerBI/Interactive_6Page_Dashboard.html).

## 11. Important KPIs
| KPI | Verified Value | Context |
| :--- | :--- | :--- |
| **Total Sales Revenue** | **₹20.43 Crore** (`₹20,43,11,827`) | Across `17,635` discounted orders (`2,365` 0%-discount rows = `₹0`) |
| **Total Orders Placed** | **20,000** | `12,676` unique product titles across `33` categories |
| **Total Quantity Sold** | **5,084,444 Units** (`5.08M`) | Average `254.22` units per order |
| **Average Order Value (AOV)** | **₹10,215.59** | Mean discounted unit price: `₹1,967.66` |
| **Average Discount %** | **40.37%** | `41.9%` of orders fall in the `50%+` discount bracket |
| **Rated Catalog Coverage** | **9.24%** (`1,849` SKUs) | Rated-only average score: **3.81★** (`90.76%` unrated) |

## 12. Business Insights
- **Clothing (`₹7.05 Cr`) and Jewellery (`₹3.64 Cr`)** generate **52.3%** (`₹10.69 Cr`) of total revenue across all 33 categories.
- **50%+ markdowns drive `₹13.18 Cr` (`64.5%`) of revenue**, yet average units per order stays flat (`251.5–259.3` units) across all discount tiers—showing discounts concentrate catalog volume rather than lifting per-SKU unit velocity.
- **Mid (`₹500–₹1,499`: `₹10.85 Cr`) and Premium (`₹1,500–₹4,999`: `₹6.43 Cr`) price bands** account for **84.6%** of gross sales.
- **South India leads regionally (`₹10.10 Cr`, `49.5%`)** across Bengaluru, Chennai, and Hyderabad, while city-level demand is evenly balanced across all 6 metros (`₹3.33 Cr – ₹3.46 Cr`).
- **November 2023 peaked at `₹2.36 Cr` (`+2.04% MoM`)**, and weekday demand is steady from Monday (`₹2.98 Cr`) through Sunday (`₹2.87 Cr`).

## 13. Dashboard Screenshots

### Page 1: Executive Sales Overview
![Page 1 Executive Sales Overview](./PowerBI/Dashboard_Screenshots/page1_executive_sales_overview.png)

### Page 2: Product Performance
![Page 2 Product Performance](./PowerBI/Dashboard_Screenshots/page2_product_performance.png)

### Page 3: Brand & Buyer Segment Analysis
![Page 3 Brand and Buyer Segment Analysis](./PowerBI/Dashboard_Screenshots/page3_customer_and_brand_analysis.png)

### Page 4: Regional Sales Analysis
![Page 4 Regional Sales Analysis](./PowerBI/Dashboard_Screenshots/page4_regional_sales_analysis.png)

### Page 5: Order & Promotional Discount Analysis
![Page 5 Order and Discount Analysis](./PowerBI/Dashboard_Screenshots/page5_payment_and_order_analysis.png)

### Page 6: Time-Based Sales Analysis
![Page 6 Time Based Sales Analysis](./PowerBI/Dashboard_Screenshots/page6_time_based_sales_analysis.png)

## 14. Project Folder Structure
```text
Flipkart-Sales-Analysis/
├── README.md
├── Dataset/
│   ├── raw_data/
│   │   ├── flipkart_raw_input.csv
│   │   └── date_dimension.csv
│   ├── cleaned_data/
│   │   ├── flipkart_cleaned.csv
│   │   └── date_dimension_cleaned.csv
│   └── data_dictionary.xlsx
├── Excel/
│   ├── cleaned_sales_data.xlsx
│   ├── data_quality_report.xlsx
│   └── data_cleaning_documentation.md
├── SQL/
│   ├── 01_database_creation.sql
│   ├── 02_table_creation.sql
│   ├── 03_data_validation.sql
│   ├── 04_basic_analysis.sql
│   ├── 05_intermediate_analysis.sql
│   ├── 06_advanced_analysis.sql
│   └── 07_business_questions.sql
├── PowerBI/
│   ├── Interactive_6Page_Dashboard.html
│   ├── PowerQuery_M_Script.pq
│   ├── DAX_Measures.md
│   ├── Data_Model.md
│   └── Dashboard_Screenshots/
│       ├── page1_executive_sales_overview.png
│       ├── page2_product_performance.png
│       ├── page3_customer_and_brand_analysis.png
│       ├── page4_regional_sales_analysis.png
│       ├── page5_payment_and_order_analysis.png
│       └── page6_time_based_sales_analysis.png
├── Reports/
│   ├── Business_Insights.md
│   └── Final_Project_Report.pdf
└── Documentation/
    ├── Project_Overview.md
    ├── Data_Cleaning_Process.md
    ├── SQL_Analysis.md
    ├── PowerBI_Documentation.md
    └── Resume_And_Interview_Prep.md
```

## 15. How to Run the Project
1. **Excel:** Open `Excel/cleaned_sales_data.xlsx` to inspect live `SUMIFS`/`COUNTIFS` KPIs, native charts, conditional formatting, and untouched raw backup data.
2. **SQL Server:** Execute `SQL/01_database_creation.sql` through `SQL/07_business_questions.sql` sequentially in SSMS or Azure Data Studio after updating the `BULK INSERT` path in script `02`.
3. **Interactive Dashboard:** Double-click `PowerBI/Interactive_6Page_Dashboard.html` in any web browser for instant cross-filtering across all 6 dashboard pages, or paste `PowerBI/PowerQuery_M_Script.pq` and `PowerBI/DAX_Measures.md` into Power BI Desktop.

## 16. Key Learnings
- Always audit zero values semantically before aggregating (`0.0` ratings = *"Not Yet Rated"* vs. genuine zero ratings).
- Validate categorical dimension fields (`brand`) for attribute spillover (`Regular`, `Slim`, `Black`) before publishing top-N rankings.
- Document schema gaps transparently rather than fabricating columns or unsupported KPIs.

## 17. Conclusion
This project demonstrates a complete, auditable analytics workflow—transforming raw catalog and order data into validated SQL intelligence, interactive BI visuals, and concrete margin and merchandising recommendations.
