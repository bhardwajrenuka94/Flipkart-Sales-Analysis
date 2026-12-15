-- ============================================================================
-- 01_database_creation.sql
-- Project: Flipkart E-Commerce Sales Analysis (Excel, SQL & Power BI)
-- Author: Renuka Bhardwaj
-- Purpose: Create dedicated analytical database and configure environment
-- ============================================================================

-- SQL Server (T-SQL) Syntax:
IF DB_ID('FlipkartSalesDB') IS NOT NULL
BEGIN
    ALTER DATABASE FlipkartSalesDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FlipkartSalesDB;
END;
GO

CREATE DATABASE FlipkartSalesDB;
GO

USE FlipkartSalesDB;
GO

-- Verify active database context
SELECT DB_NAME() AS active_database, GETDATE() AS created_timestamp;
GO
