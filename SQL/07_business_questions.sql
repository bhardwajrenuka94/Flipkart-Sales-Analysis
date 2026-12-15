-- ============================================================================
-- 07_business_questions.sql
-- Purpose: Direct SQL answers to all 15 Phase-4 Business Questions
-- Note: Questions relying on absent schema columns (payment_method, order_status,
--       customer_id) are explicitly documented without fabricating data.
-- ============================================================================

USE FlipkartSalesDB;
GO

-- Q1, Q2, Q3, Q9: Total Sales Revenue, Total Orders, Total Quantity Sold & AOV
SELECT
    ROUND(SUM(revenue), 2)          AS q1_total_sales_revenue_inr,
    COUNT(*)                        AS q2_total_orders_placed,
    SUM(units_sold)                 AS q3_total_quantity_sold,
    ROUND(AVG(revenue), 2)          AS q9_average_order_value_inr
FROM fact_flipkart_sales;

-- Q4: Top 10 Products by Revenue
SELECT TOP 10
    product_name,
    Category,
    brand,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
GROUP BY product_name, Category, brand
ORDER BY total_revenue DESC;

-- Q5: Best-Performing Product Categories (Top 10)
SELECT TOP 10
    Category,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
GROUP BY Category
ORDER BY total_revenue DESC;

-- Q6: Cities Generating the Highest Revenue
SELECT
    city,
    state,
    region,
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
GROUP BY city, state, region
ORDER BY total_revenue DESC;

-- Q7 & Q12: Monthly Sales Trends & Month-over-Month (MoM) Sales Growth %
WITH m_sales AS (
    SELECT
        month,
        COUNT(*) AS orders,
        SUM(units_sold) AS units,
        ROUND(SUM(revenue), 2) AS revenue
    FROM fact_flipkart_sales
    GROUP BY month
)
SELECT
    month AS q7_month,
    orders,
    units,
    revenue,
    ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
          / NULLIF(LAG(revenue) OVER (ORDER BY month), 0), 2) AS q12_mom_growth_pct
FROM m_sales
ORDER BY month;

-- Q8: Most Popular Payment Methods -> SCHEMA GAP AUDIT
-- Note: No payment_method column exists in flipkart_cleaned.csv or date_dimension.csv.
SELECT 'Unavailable in source schema (no payment_method column)' AS q8_payment_method_status;

-- Q10: Return and Cancellation Rates -> SCHEMA GAP AUDIT
-- Note: No order_status / return / cancellation column exists in source CSVs.
SELECT 'Unavailable in source schema (no order_status column)' AS q10_return_cancellation_status;

-- Q11: Highest-Value Customers -> SCHEMA GAP AUDIT + Top Brand Proxy
-- Note: customer_id is absent in source CSVs; Top 5 Revenue-Driving Brands shown as closest entity.
SELECT TOP 5
    brand AS top_brand_entity,
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
WHERE brand <> 'Unknown'
GROUP BY brand
ORDER BY total_revenue DESC;

-- Q13: Lowest-Selling Products (Bottom 10 Active Revenue SKUs + Zero-Revenue Count)
SELECT TOP 10
    product_name,
    Category,
    brand,
    units_sold,
    ROUND(revenue, 2) AS revenue
FROM fact_flipkart_sales
WHERE revenue > 0
ORDER BY revenue ASC, units_sold ASC;

-- Q14: Best-Performing Regions
SELECT
    region,
    COUNT(DISTINCT city) AS cities_covered,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2) AS regional_share_pct
FROM fact_flipkart_sales
GROUP BY region
ORDER BY total_revenue DESC;

-- Q15: Data-Backed Business Opportunities Summary
SELECT
    'Unrated Catalog Review Campaign' AS opportunity_area,
    COUNT(*) AS addressable_skus,
    ROUND(SUM(revenue), 2) AS addressable_revenue_inr
FROM fact_flipkart_sales
WHERE Rating_Status = 'Not Rated'
UNION ALL
SELECT
    'High-Rated (4.5+) Hidden Gem Promotion',
    COUNT(*),
    ROUND(SUM(revenue), 2)
FROM fact_flipkart_sales
WHERE product_rating_clean >= 4.5;
