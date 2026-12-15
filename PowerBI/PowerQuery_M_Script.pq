// ============================================================================
// POWER QUERY (M) TRANSFORMATION SCRIPT — FLIPKART SALES ANALYSIS
// Copy into Power BI Desktop -> Home -> Transform Data -> Advanced Editor
// ============================================================================

// 1) FACT TABLE: fact_flipkart_sales
let
    Source = Csv.Document(File.Contents("Dataset\cleaned_data\flipkart_cleaned.csv"), [Delimiter=",", Columns=22, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TypedColumns = Table.TransformColumnTypes(PromotedHeaders, {
        {"order_id", type text},
        {"product_name", type text},
        {"brand", type text},
        {"Category", type text},
        {"city", type text},
        {"state", type text},
        {"region", type text},
        {"order_date", type date},
        {"month", type text},
        {"quarter", type text},
        {"weekday", type text},
        {"weekday_num", Int64.Type},
        {"retail_price", Currency.Type},
        {"discounted_price", Currency.Type},
        {"discount_pct", type number},
        {"discount_band", type text},
        {"price_band", type text},
        {"units_sold", Int64.Type},
        {"revenue", Currency.Type},
        {"revenue_flag", type text},
        {"product_rating_clean", type number},
        {"Rating_Status", type text}
    }),
    TrimmedText = Table.TransformColumns(TypedColumns, {
        {"product_name", Text.Trim, type text},
        {"brand", Text.Trim, type text},
        {"Category", Text.Trim, type text},
        {"city", Text.Trim, type text}
    }),
    AddDiscountSort = Table.AddColumn(TrimmedText, "DiscountSort", each
        if [discount_band] = "0-10%" then 1
        else if [discount_band] = "10-30%" then 2
        else if [discount_band] = "30-50%" then 3
        else 4, Int64.Type),
    AddPriceBandSort = Table.AddColumn(AddDiscountSort, "PriceBandSort", each
        if [price_band] = "Budget (<500)" then 1
        else if [price_band] = "Mid (500-1500)" then 2
        else if [price_band] = "Premium (1500-5000)" then 3
        else 4, Int64.Type)
in
    AddPriceBandSort

// 2) DIMENSION TABLE: dim_date
/*
let
    Source = Csv.Document(File.Contents("Dataset\cleaned_data\date_dimension_cleaned.csv"), [Delimiter=",", Columns=10, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TypedDate = Table.TransformColumnTypes(PromotedHeaders, {
        {"Date", type date},
        {"DateKey", Int64.Type},
        {"Year", Int64.Type},
        {"Quarter", type text},
        {"MonthNum", Int64.Type},
        {"MonthName", type text},
        {"MonthYear", type text},
        {"Weekday", type text},
        {"WeekdayNum", Int64.Type},
        {"IsWeekend", type logical}
    })
in
    TypedDate
*/
