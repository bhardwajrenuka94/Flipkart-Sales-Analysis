-- ============================================================================
-- 04_basic_analysis.sql
-- Purpose: Core executive KPIs, catalog breadth, and overall sales baseline
-- ============================================================================

USE FlipkartSalesDB;
GO

-- 1. Executive Headline KPIs
SELECT
    COUNT(*)                                                                  AS total_orders,
    COUNT(DISTINCT product_name)                                              AS distinct_products,
    COUNT(DISTINCT Category)                                                  AS total_categories,
    COUNT(DISTINCT city)                                                      AS total_cities,
    SUM(units_sold)                                                           AS total_units_sold,
    ROUND(SUM(revenue), 2)                                                    AS total_revenue_inr,
    ROUND(SUM(revenue) / 10000000.0, 2)                                       AS total_revenue_crores,
    ROUND(AVG(revenue), 2)                                                    AS avg_order_value_inr,
    ROUND(AVG(discounted_price), 2)                                           AS avg_selling_price_inr,
    ROUND(AVG(discount_pct), 2)                                               AS avg_discount_pct,
    ROUND(AVG(CASE WHEN product_rating_clean > 0 THEN product_rating_clean END), 2) AS avg_rating_rated_only
FROM fact_flipkart_sales;

-- 2. Geographic Coverage Overview
SELECT
    region,
    state,
    city,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
GROUP BY region, state, city
ORDER BY total_revenue DESC;
