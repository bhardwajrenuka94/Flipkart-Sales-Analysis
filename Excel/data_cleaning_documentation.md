# Excel Data Cleaning & Quality Assurance Documentation

## 1. Overview
This document details the end-to-end data cleaning, validation, and feature engineering pipeline executed on the raw Flipkart e-commerce dataset (`20,000` product-level order rows) and calendar lookup table (`365` daily rows).

## 2. Raw Data Audit Findings
1. **Empty Trailing Columns:** `flipkart_cleaned.csv` contained 5 empty columns (`Unnamed: 15` through `Unnamed: 19`) with 100% null values.
2. **Date Format Mismatch:** `order_date` was stored in `DD-MM-YYYY` string format (`01-04-2023` to `28-12-2023`), whereas `date_dimension.csv` used ISO `YYYY-MM-DD` (`2023-01-01` to `2023-12-31`).
3. **Brand Field Noise & Missing Entries:** 3 rows had missing `brand` entries, 5,861 rows were labeled `"Unknown"`, and **1,674 rows** contained apparel fit or color descriptors (`Regular`, `Slim`, `Black`, `White`, `Red`, `Pink`, `Purple`, `Blue`, `Regular Fit`, `Beige`, `Multicolor`, `Grey`, `Maroon`, `Slim Fit`, etc.) inside the `brand` column.
4. **Rating Field Zero-Coding (`product_rating_clean = 0`):** 18,151 of 20,000 products (`90.76%`) had a rating value of `0.0`, denoting *"Not Yet Rated"* rather than an authentic 0-star customer score.
5. **Zero-Revenue Full-MRP Records:** 2,365 rows (`11.83%`) had `discount_pct = 0` (`retail_price = discounted_price`) and a recorded `revenue` of `₹0`. Rather than fabricating synthetic revenue figures, these records were preserved and tagged via `revenue_flag`.
6. **Absent Schema Fields:** `customer_id`, `payment_method`, `order_status` (returns/cancellations), and `cost_price` (profit) do not exist in the source files and were explicitly documented in `Dataset/data_dictionary.xlsx`.

## 3. Excel Cleaning Steps & Formulas Applied
| Step | Target Column(s) | Excel Formula / Technique | Business Purpose |
| :--- | :--- | :--- | :--- |
| **1. Text Hygiene** | `product_name`, `brand`, `Category`, `city` | `=TRIM(CLEAN(B2))` | Removes leading/trailing spaces and non-printable control characters. |
| **2. Surrogate PK** | `order_id` | `="ORD-"&TEXT(ROW()-1,"00000")` | Establishes a unique primary key (`ORD-00001` to `ORD-20000`). |
| **3. Date Standardization** | `order_date`, `month`, `quarter`, `weekday` | `=TEXT(DATEVALUE(E2),"yyyy-mm-dd")` | Aligns fact dates with `date_dimension.csv` (`Date`) for star-schema joins. |
| **4. Geography Enrichment** | `state`, `region` | `=XLOOKUP(E2, CityLookup, RegionLookup)` | Maps the 6 metro cities into Indian States and Macro-Regions (`South`, `West`, `North`). |
| **5. Brand Standardization** | `brand` | `=IF(OR(ISBLANK(B2), COUNTIF(NoiseList, B2)>0), "Unknown", B2)` | Eliminates color/fit noise from Top Brand rankings while keeping revenue rows intact. |
| **6. Rating Isolation** | `Rating_Status` | `=IF(U2>0, "Rated", "Not Rated")` | Prevents 18,151 unrated `0.0` scores from skewing average product ratings downward. |
| **7. Revenue Flagging** | `revenue_flag` | `=IF(S2=0, "Zero-Revenue (0% Discount MRP)", "Valid Revenue")` | Audits the 2,365 zero-discount rows transparently. |
| **8. Dynamic KPIs** | `Executive_KPI_Summary` | `SUMIFS`, `COUNTIFS`, `AVERAGEIFS`, `IFERROR` | Builds live summary tables and native Excel charts without hardcoded numbers. |

## 4. Verification Summary
- **Pre-Clean Rows:** 20,000 | **Post-Clean Rows:** 20,000 (100% revenue preserved: `₹20,43,11,827`)
- **Total Units Sold:** `5,084,444` | **Average Discount:** `40.37%`
- **Orphan Foreign Keys (`order_date` vs `date_dimension`):** `0`
