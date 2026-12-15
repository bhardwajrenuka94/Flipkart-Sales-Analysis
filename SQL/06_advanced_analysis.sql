-- ============================================================================
-- 06_advanced_analysis.sql
-- Purpose: CTEs, Window Functions (LAG, Running Totals, DENSE_RANK),
--          Star-Schema Date Joins, and Hidden Gem Opportunity Detection
-- ============================================================================

USE FlipkartSalesDB;
GO

-- 1. Monthly Revenue Trend, Cumulative Running Total & MoM Growth %
WITH monthly_metrics AS (
    SELECT
        d.month_num,
        f.month AS sales_month,
        COUNT(*) AS total_orders,
        SUM(f.units_sold) AS total_units,
        ROUND(SUM(f.revenue), 2) AS monthly_revenue
    FROM fact_flipkart_sales f
    INNER JOIN dim_date d ON f.order_date = d.full_date
    GROUP BY d.month_num, f.month
)
SELECT
    sales_month,
    total_orders,
    total_units,
    monthly_revenue,
    SUM(monthly_revenue) OVER (ORDER BY month_num ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total_revenue,
    LAG(monthly_revenue) OVER (ORDER BY month_num) AS prev_month_revenue,
    ROUND(
        100.0 * (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month_num))
        / NULLIF(LAG(monthly_revenue) OVER (ORDER BY month_num), 0),
        2
    ) AS mom_growth_pct
FROM monthly_metrics
ORDER BY month_num;

-- 2. Star-Schema Weekday vs. Weekend Performance
SELECT
    d.weekday_num,
    d.weekday,
    d.is_weekend,
    COUNT(*) AS total_orders,
    SUM(f.units_sold) AS total_units,
    ROUND(SUM(f.revenue), 2) AS total_revenue,
    ROUND(100.0 * SUM(f.revenue) / SUM(SUM(f.revenue)) OVER (), 2) AS revenue_share_pct
FROM fact_flipkart_sales f
INNER JOIN dim_date d ON f.order_date = d.full_date
GROUP BY d.weekday_num, d.weekday, d.is_weekend
ORDER BY d.weekday_num;

-- 3. Top 3 Ranked Products Within Each of the Top 5 Categories (DENSE_RANK)
WITH top_categories AS (
    SELECT TOP 5 Category
    FROM fact_flipkart_sales
    GROUP BY Category
    ORDER BY SUM(revenue) DESC
),
ranked_products AS (
    SELECT
        f.Category,
        f.product_name,
        f.brand,
        SUM(f.units_sold) AS total_units,
        ROUND(SUM(f.revenue), 2) AS total_revenue,
        DENSE_RANK() OVER (PARTITION BY f.Category ORDER BY SUM(f.revenue) DESC) AS category_rank
    FROM fact_flipkart_sales f
    INNER JOIN top_categories tc ON f.Category = tc.Category
    GROUP BY f.Category, f.product_name, f.brand
)
SELECT Category, category_rank, product_name, brand, total_units, total_revenue
FROM ranked_products
WHERE category_rank <= 3
ORDER BY Category, category_rank;

-- 4. "Hidden Gems" — Highly Rated Products (4.5+) with Strong Quality but Moderate Scale
SELECT TOP 15
    product_name,
    brand,
    Category,
    ROUND(AVG(product_rating_clean), 2) AS avg_rating,
    SUM(units_sold) AS total_units,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_flipkart_sales
WHERE product_rating_clean >= 4.5
GROUP BY product_name, brand, Category
ORDER BY avg_rating DESC, total_revenue DESC;
