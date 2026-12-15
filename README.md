# 🛒 Flipkart E-Commerce Sales Analysis — Excel, SQL & Power BI

![Excel](https://img.shields.io/badge/Excel-Data%20Cleaning%20%26%20Audit-217346?style=flat-square&logo=microsoft-excel)
![SQL](https://img.shields.io/badge/SQL%20Server-Star%20Schema%20%26%20Window%20Functions-CC2927?style=flat-square&logo=microsoft-sql-server)
![Power BI](https://img.shields.io/badge/Power%20BI-DAX%20%26%206--Page%20BI%20Suite-F2C811?style=flat-square&logo=power-bi)

An end-to-end Data Analyst portfolio project evaluating **20,000 Flipkart product order records** (**₹20.43 Crore** gross revenue, **5.08M units sold**) joined in a star schema to a **365-day calendar dimension** across **33 categories** and **6 Indian metro cities** (`Apr 2023 – Dec 2023`).

---

## 📌 Headline KPIs

| Metric | Verified Result | Analytical Context |
| :--- | :--- | :--- |
| **Total Gross Revenue** | **₹20.43 Crore** (`₹20,43,11,827`) | Across `17,635` discounted orders (`2,365` 0%-discount rows = `₹0`) |
| **Total Orders / SKUs** | **20,000 Orders** | `12,676` unique product titles across `33` categories |
| **Total Quantity Sold** | **5,084,444 Units** (`5.08M`) | Average `254.22` units per order |
| **Average Order Value** | **₹10,215.59** | Mean discounted selling price: `₹1,967.66` |
| **Average Discount %** | **40.37%** | `41.9%` of catalog orders sit in the `50%+` discount tier |
| **Rated Catalog Share** | **9.24%** (`1,849` SKUs) | True rated-only mean: **3.81★** (`90.76%` unrated) |

---

## 📊 Dashboard Previews (6-Page BI Suite)

> **Interactive Version:** Open [`PowerBI/Interactive_6Page_Dashboard.html`](./PowerBI/Interactive_6Page_Dashboard.html) in any browser for live cross-filtering by Region, City, and Discount Tier. Power BI Desktop implementation scripts are in [`PowerQuery_M_Script.pq`](./PowerBI/PowerQuery_M_Script.pq), [`Data_Model.md`](./PowerBI/Data_Model.md), and [`DAX_Measures.md`](./PowerBI/DAX_Measures.md).

### 1. Executive Sales Overview
![Executive Sales Overview](./PowerBI/Dashboard_Screenshots/page1_executive_sales_overview.png)

### 2. Product & Category Performance
![Product Performance](./PowerBI/Dashboard_Screenshots/page2_product_performance.png)

### 3. Brand & Buyer Segment Analysis
![Brand and Buyer Segment Analysis](./PowerBI/Dashboard_Screenshots/page3_customer_and_brand_analysis.png)

### 4. Regional, State & City Sales Analysis
![Regional Sales Analysis](./PowerBI/Dashboard_Screenshots/page4_regional_sales_analysis.png)

### 5. Order & Promotional Discount Audit
![Order and Discount Analysis](./PowerBI/Dashboard_Screenshots/page5_payment_and_order_analysis.png)

### 6. Time-Based Sales Analysis
![Time Based Sales Analysis](./PowerBI/Dashboard_Screenshots/page6_time_based_sales_analysis.png)

---

## 🧹 Data Quality Traps Caught & Resolved

Full audit logs are documented in [`Excel/data_cleaning_documentation.md`](./Excel/data_cleaning_documentation.md) and [`Excel/data_quality_report.xlsx`](./Excel/data_quality_report.xlsx):

- **90.76% Unrated Zero Trap (`product_rating_clean = 0`):** `18,151` of `20,000` SKUs carried `0.0` (*"Not Yet Rated"*). Filtering `WHERE rating > 0` at the query level silently dropped `₹18.61 Cr` of revenue; isolated unrated zeros via `Rating_Status` and `AVG(CASE WHEN ...)` to preserve full revenue totals and compute the true **3.81★** average.
- **Brand Attribute Noise (`1,674` rows):** Mapped missing brands and non-brand apparel descriptors (`Regular`, `Slim`, `Black`, `White`, `Pink`, `Red`, etc.) to `"Unknown"` so genuine brands (**Allure Auto** at `₹81.72 L`, **TheLostPuppy** at `₹36.99 L`) rank accurately.
- **Date & Schema Hygiene:** Standardized `order_date` from `DD-MM-YYYY` to ISO `YYYY-MM-DD` (`0` orphan keys against `dim_date`), removed 5 empty trailing columns, and flagged `2,365` zero-discount full-MRP rows carrying `₹0` recorded revenue (`revenue_flag`).
- **Schema Transparency:** Absent source fields (`customer_id`, `payment_method`, `order_status`, `cost_price`) are documented in [`Dataset/data_dictionary.xlsx`](./Dataset/data_dictionary.xlsx) without synthetic fabrication.

---

## 💡 Key Business Insights & Recommendations

- **Category Concentration:** **Clothing (`₹7.05 Cr`, `34.5%`)** and **Jewellery (`₹3.64 Cr`, `17.8%`)** generate **52.3%** (`₹10.69 Cr`) of total revenue across all 33 categories.
- **Discount Velocity Plateau:** While the **50%+ discount tier drives `₹13.18 Cr` (`64.5%`)** of revenue, average units per order remains flat (`251.5–259.3` units) across all discount tiers—showing heavy markdowns concentrate catalog volume rather than lifting per-SKU unit velocity.
- **Price-Tier Sweet Spot:** **Mid (`₹500–₹1,499`: `₹10.85 Cr`)** and **Premium (`₹1,500–₹4,999`: `₹6.43 Cr`)** tiers capture **84.6%** of gross sales.
- **Geographic & Calendar Stability:** **South India leads regionally (`₹10.10 Cr`, `49.5%`)**, city revenue is tightly balanced across all 6 metros (`₹3.33 Cr – ₹3.46 Cr`), and monthly sales peaked in **November 2023 (`₹2.36 Cr`, `+2.04% MoM`)**.
- **Actionable Next Steps:** Launch automated post-delivery review prompts for the `90.76%` unrated catalog, merchandise `5.0★` "hidden gem" SKUs on category landing pages, and A/B test `35%–45%` discount caps on high-demand Mid/Premium SKUs to protect margin.

---

## 📁 Repository Structure & Quick Links

| Folder | Key Deliverables |
| :--- | :--- |
| **[`Dataset/`](./Dataset/)** | [`flipkart_cleaned.csv`](./Dataset/cleaned_data/flipkart_cleaned.csv), [`date_dimension_cleaned.csv`](./Dataset/cleaned_data/date_dimension_cleaned.csv), [`data_dictionary.xlsx`](./Dataset/data_dictionary.xlsx) & untouched `raw_data/` |
| **[`Excel/`](./Excel/)** | [`cleaned_sales_data.xlsx`](./Excel/cleaned_sales_data.xlsx) (live `SUMIFS`/`COUNTIFS` & charts), [`data_quality_report.xlsx`](./Excel/data_quality_report.xlsx), [`data_cleaning_documentation.md`](./Excel/data_cleaning_documentation.md) |
| **[`SQL/`](./SQL/)** | 7 modular T-SQL scripts ([`01_database_creation.sql`](./SQL/01_database_creation.sql) → [`07_business_questions.sql`](./SQL/07_business_questions.sql)) covering DDL, validation, CTEs, `LAG()`, `DENSE_RANK()` & 15 business questions |
| **[`PowerBI/`](./PowerBI/)** | [`Interactive_6Page_Dashboard.html`](./PowerBI/Interactive_6Page_Dashboard.html), [`PowerQuery_M_Script.pq`](./PowerBI/PowerQuery_M_Script.pq), [`DAX_Measures.md`](./PowerBI/DAX_Measures.md), [`Data_Model.md`](./PowerBI/Data_Model.md) & 6 PNGs |
| **[`Reports/`](./Reports/)** | [`Final_Project_Report.pdf`](./Reports/Final_Project_Report.pdf) & [`Business_Insights.md`](./Reports/Business_Insights.md) |
| **[`Documentation/`](./Documentation/)** | Architecture guides & [`Resume_And_Interview_Prep.md`](./Documentation/Resume_And_Interview_Prep.md) (30 Q&As) |

---

*Built by **Renuka Bhardwaj** | Data Analyst Portfolio (`Excel` • `SQL` • `Power BI`)*
