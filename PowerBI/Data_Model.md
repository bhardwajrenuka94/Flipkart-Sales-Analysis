# Power BI Star-Schema Data Model & Report Specification

## 1. Star-Schema Architecture
- **Fact Table:** `fact_flipkart_sales` (`20,000` rows, `22` columns)
- **Date Dimension:** `dim_date` (`365` rows, `10` columns covering `2023-01-01` to `2023-12-31`)
- **Disconnected Measure Container:** `_Measures` (holds all 14 production DAX measures)

### Relationship Definition
| From Table (Many) | From Column | To Table (One) | To Column | Cardinality | Cross-Filter Direction | Active |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `fact_flipkart_sales` | `order_date` | `dim_date` | `Date` | Many-to-One (`*:1`) | Single (`dim_date` → `fact_flipkart_sales`) | Yes |

## 2. Sort-by-Column Rules (Prevents Alphabetical Visual Bugs)
- `dim_date[MonthName]` → Sort by `dim_date[MonthNum]`
- `dim_date[MonthYear]` → Sort by `dim_date[MonthNum]`
- `dim_date[Weekday]` → Sort by `dim_date[WeekdayNum]` (`1` = Monday .. `7` = Sunday)
- `fact_flipkart_sales[discount_band]` → Sort by `fact_flipkart_sales[DiscountSort]` (`0-10%`, `10-30%`, `30-50%`, `50%+`)
- `fact_flipkart_sales[price_band]` → Sort by `fact_flipkart_sales[PriceBandSort]` (`Budget` → `Luxury`)

## 3. Drill-Through & Custom Tooltips
- **Category Drill-Through Page:** Configure `fact_flipkart_sales[Category]` as a drill-through filter so right-clicking any category bar reveals SKU-level price, discount, and rating distributions.
- **Custom Report Page Tooltip:** Canvas `320 × 200 px` showing `Total Revenue`, `Total Quantity Sold`, `Average Order Value`, and `Avg Rating (Rated Only)` on hover.
