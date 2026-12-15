# SQL Analysis Architecture (`SQL/01` – `07`)

1. `01_database_creation.sql`: Creates `FlipkartSalesDB`.
2. `02_table_creation.sql`: Defines `dim_date` (`PK`) and `fact_flipkart_sales` (`PK`, `FK`, `CHECK` constraints, and 5 analytical indexes) plus `BULK INSERT` commands.
3. `03_data_validation.sql`: Verifies row counts (`20,000` / `365`), zero orphan FKs, `Rating_Status` split, and `revenue_flag` audit.
4. `04_basic_analysis.sql`: Computes headline KPIs (`₹20.43 Cr`, `20,000` orders, `5.08M` units, `₹10,215.59` AOV).
5. `05_intermediate_analysis.sql`: Aggregates Category, Discount Tier, Price Band, Rating Band, and Top 10 Genuine Brands.
6. `06_advanced_analysis.sql`: Uses CTEs, `LAG()` MoM growth, running totals (`SUM() OVER`), `DENSE_RANK()` top products per category, and `dim_date` weekday joins.
7. `07_business_questions.sql`: Directly answers all 15 Phase-4 business questions with explicit schema-gap notes for absent columns.
