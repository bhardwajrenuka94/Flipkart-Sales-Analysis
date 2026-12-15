-- ============================================================================
-- 05_intermediate_analysis.sql
-- Purpose: Multi-dimensional grouping across Categories, Discount Tiers,
--          MRP Price Bands, Rating Bands, and Cleaned Brands
-- ============================================================================

USE FlipkartSalesDB;
GO

-- 1. Category Performance (Isolating Unrated Zeros from AVG Rating)
SELECT
    Category,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2) AS revenue_share_pct,
    ROUND(AVG(discount_pct), 2) AS avg_discount_pct,
    ROUND(AVG(CASE WHEN product_rating_clean > 0 THEN product_rating_clean END), 2) AS avg_rating
FROM fact_flipkart_sales
GROUP BY Category
ORDER BY total_revenue DESC;

-- 2. Discount Tier Elasticity Analysis (0-10%, 10-30%, 30-50%, 50%+)
SELECT
    discount_band,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(AVG(CAST(units_sold AS FLOAT)), 1) AS avg_units_per_order,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2) AS revenue_share_pct
FROM fact_flipkart_sales
GROUP BY discount_band
ORDER BY MIN(discount_pct);

-- 3. MRP Price Band Performance
SELECT
    price_band,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(100.0 * SUM(revenue) / SUM(SUM(revenue)) OVER (), 2) AS revenue_share_pct
FROM fact_flipkart_sales
GROUP BY price_band
ORDER BY MIN(retail_price);

-- 4. Rating Band vs. Sales Performance (Gap-Free Bounds, Rated SKUs Only)
SELECT
    CASE
        WHEN product_rating_clean < 3.0 THEN '1.0-2.9 Poor'
        WHEN product_rating_clean < 4.0 THEN '3.0-3.9 Average'
        WHEN product_rating_clean < 4.5 THEN '4.0-4.4 Good'
        ELSE '4.5+ Excellent'
    END AS rating_band,
    COUNT(*) AS rated_orders,
    ROUND(AVG(CAST(units_sold AS FLOAT)), 1) AS avg_units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
WHERE product_rating_clean > 0
GROUP BY
    CASE
        WHEN product_rating_clean < 3.0 THEN '1.0-2.9 Poor'
        WHEN product_rating_clean < 4.0 THEN '3.0-3.9 Average'
        WHEN product_rating_clean < 4.5 THEN '4.0-4.4 Good'
        ELSE '4.5+ Excellent'
    END
ORDER BY MIN(product_rating_clean);

-- 5. Top 10 Genuine Brands (Excluding 'Unknown' & Non-Brand Apparel Tokens)
SELECT TOP 10
    brand,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(CASE WHEN product_rating_clean > 0 THEN product_rating_clean END), 2) AS avg_rating
FROM fact_flipkart_sales
WHERE brand <> 'Unknown'
GROUP BY brand
ORDER BY total_revenue DESC;
