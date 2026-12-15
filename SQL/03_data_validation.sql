-- ============================================================================
-- 03_data_validation.sql
-- Purpose: Post-load data integrity, referential integrity, anomaly audit,
--          and before/after rating filter verification
-- ============================================================================

USE FlipkartSalesDB;
GO

-- 1. Row Count Verification (Expected: 20,000 fact rows, 365 date rows)
SELECT
    (SELECT COUNT(*) FROM fact_flipkart_sales) AS fact_row_count,
    (SELECT COUNT(*) FROM dim_date)            AS dim_date_row_count;

-- 2. Primary Key Uniqueness & Null Check
SELECT
    COUNT(*)                        AS total_rows,
    COUNT(DISTINCT order_id)        AS distinct_order_ids,
    SUM(CASE WHEN brand IS NULL OR Category IS NULL OR city IS NULL OR order_date IS NULL THEN 1 ELSE 0 END) AS critical_nulls
FROM fact_flipkart_sales;

-- 3. Referential Integrity Check (Orphan order_date rows against dim_date)
SELECT COUNT(*) AS orphan_date_records
FROM fact_flipkart_sales f
LEFT JOIN dim_date d ON f.order_date = d.full_date
WHERE d.full_date IS NULL;

-- 4. Rated vs. Not Rated Catalog Split (Catches the 90.76% Unrated Zero Trap)
SELECT
    Rating_Status,
    COUNT(*) AS sku_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_skus,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2) AS pct_of_revenue
FROM fact_flipkart_sales
GROUP BY Rating_Status;

-- 5. Zero-Revenue Full-MRP Record Audit (2,365 rows where discount_pct = 0)
SELECT
    revenue_flag,
    COUNT(*) AS row_count,
    ROUND(AVG(discount_pct), 2) AS avg_discount_pct,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
GROUP BY revenue_flag;
