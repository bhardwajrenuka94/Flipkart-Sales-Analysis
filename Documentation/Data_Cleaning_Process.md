# Data Cleaning Process Summary

See `Excel/data_cleaning_documentation.md` and `Excel/data_quality_report.xlsx` for complete cell-level audit logs.
- Removed 5 empty trailing columns (`Unnamed: 15–19`).
- Engineered unique surrogate primary key `order_id` (`ORD-00001`–`ORD-20000`).
- Standardized `order_date` from `DD-MM-YYYY` to ISO `YYYY-MM-DD` (`0` unmatched keys against `dim_date`).
- Standardized `7,538` missing or non-brand apparel color/fit tokens (`Regular`, `Slim`, `Black`, `White`, `Pink`, `Red`, etc.) to `"Unknown"`.
- Isolated `18,151` unrated `0.0` product ratings via `Rating_Status` (`Rated` vs. `Not Rated`).
- Flagged `2,365` zero-discount full-MRP rows carrying `₹0` recorded revenue (`revenue_flag`).
