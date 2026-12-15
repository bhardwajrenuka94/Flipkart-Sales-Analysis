-- ============================================================================
-- 02_table_creation.sql
-- Purpose: Create Star-Schema tables (dim_date & fact_flipkart_sales),
--          enforce Primary/Foreign Keys, and load cleaned CSV data
-- ============================================================================

USE FlipkartSalesDB;
GO

-- 1. Dimension Table: Calendar Date Lookup (365 rows for 2023)
DROP TABLE IF EXISTS fact_flipkart_sales;
DROP TABLE IF EXISTS dim_date;
GO

CREATE TABLE dim_date (
    full_date    DATE         NOT NULL,
    date_key     INT          NOT NULL,
    calendar_year INT         NOT NULL,
    quarter      VARCHAR(2)   NOT NULL,
    month_num    INT          NOT NULL,
    month_name   VARCHAR(10)  NOT NULL,
    month_year   VARCHAR(10)  NOT NULL,
    weekday      VARCHAR(12)  NOT NULL,
    weekday_num  INT          NOT NULL,
    is_weekend   VARCHAR(5)   NOT NULL,
    CONSTRAINT PK_dim_date PRIMARY KEY (full_date),
    CONSTRAINT UQ_dim_date_key UNIQUE (date_key)
);
GO

-- 2. Fact Table: Product-Level Sales Records (20,000 rows)
CREATE TABLE fact_flipkart_sales (
    order_id             VARCHAR(12)    NOT NULL,
    product_name         VARCHAR(300)   NOT NULL,
    brand                VARCHAR(100)   NOT NULL,
    Category             VARCHAR(100)   NOT NULL,
    city                 VARCHAR(50)    NOT NULL,
    state                VARCHAR(50)    NOT NULL,
    region               VARCHAR(20)    NOT NULL,
    order_date           DATE           NOT NULL,
    month                VARCHAR(7)     NOT NULL,
    quarter              VARCHAR(2)     NOT NULL,
    weekday              VARCHAR(12)    NOT NULL,
    weekday_num          INT            NOT NULL,
    retail_price         DECIMAL(12,2)  NOT NULL,
    discounted_price     DECIMAL(12,2)  NOT NULL,
    discount_pct         DECIMAL(5,2)   NOT NULL,
    discount_band        VARCHAR(15)    NOT NULL,
    price_band           VARCHAR(25)    NOT NULL,
    units_sold           INT            NOT NULL,
    revenue              DECIMAL(14,2)  NOT NULL,
    revenue_flag         VARCHAR(35)    NOT NULL,
    product_rating_clean DECIMAL(3,2)   NOT NULL,
    Rating_Status        VARCHAR(15)    NOT NULL,
    CONSTRAINT PK_fact_flipkart_sales PRIMARY KEY (order_id),
    CONSTRAINT FK_fact_order_date FOREIGN KEY (order_date) REFERENCES dim_date(full_date),
    CONSTRAINT CK_prices_valid CHECK (retail_price > 0 AND discounted_price >= 0 AND discounted_price <= retail_price),
    CONSTRAINT CK_units_positive CHECK (units_sold > 0)
);
GO

-- 3. Performance Indexes for Analytical Filtering & Grouping
CREATE INDEX IX_fact_category      ON fact_flipkart_sales(Category);
CREATE INDEX IX_fact_city_region   ON fact_flipkart_sales(region, state, city);
CREATE INDEX IX_fact_order_date    ON fact_flipkart_sales(order_date);
CREATE INDEX IX_fact_discount_band ON fact_flipkart_sales(discount_band);
CREATE INDEX IX_fact_brand         ON fact_flipkart_sales(brand);
GO

-- 4. Data Import Instructions (Update file paths to local repository path)
/*
BULK INSERT dim_date
FROM 'C:\path\to\Flipkart-Sales-Analysis\Dataset\cleaned_data\date_dimension_cleaned.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', TABLOCK);

BULK INSERT fact_flipkart_sales
FROM 'C:\path\to\Flipkart-Sales-Analysis\Dataset\cleaned_data\flipkart_cleaned.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', CODEPAGE = '65001', TABLOCK);
*/
