# Power BI Development & Dashboard Guide

## Why `.pbix` Is Provided as Implementation Specs + Interactive HTML + High-Res Renders
Binary `.pbix` files use a proprietary Microsoft Tabular/SSAS archive format that cannot be synthesized reliably from scratch in headless Linux environments without corrupting the data model. Instead, this folder provides:
1. `PowerQuery_M_Script.pq`: Ready-to-paste M code for Power BI Desktop Advanced Editor.
2. `Data_Model.md`: Star-schema relationship (`dim_date[Date] 1:* fact_flipkart_sales[order_date]`) and Sort-by-Column rules.
3. `DAX_Measures.md`: 14 verified DAX measures + schema gap audit.
4. `Interactive_6Page_Dashboard.html`: Self-contained interactive 6-page dashboard runnable in any browser.
5. `Dashboard_Screenshots/`: 6 high-resolution 16:9 visual renders (`page1`–`page6`).
