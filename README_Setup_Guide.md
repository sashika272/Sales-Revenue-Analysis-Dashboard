# Sales & Revenue Analysis Dashboard — Power BI

## Project contents
- `Sales_Data.csv` — 1,200-row synthetic sales dataset for import into Power BI.
- `Sales_Data.xlsx` — same dataset plus a data dictionary.
- `DAX_Measures.dax` — Date table and KPI / time-intelligence measures.
- `Power_Query_M.pq` — sample CSV import and type-cleaning query.
- `PowerBI_Theme.json` — professional navy/teal report theme.

## Important data note
This is a realistic **synthetic demonstration dataset**, not real company data. Currency is INR (₹). Dates range from 2024-01-01 through 2025-11-01.

## Build the report in Power BI Desktop
1. Open Power BI Desktop.
2. Select **Get data > Text/CSV**, choose `Sales_Data.csv`, then select **Transform Data**.
3. Confirm data types. Rename the imported query/table to **Sales**. Select **Close & Apply**.
4. Create a Date table: copy the `Date = ...` expression at the top of `DAX_Measures.dax` into **Modeling > New table**.
5. In Model view, relate `Date[Date]` (one) to `Sales[OrderDate]` (many). Mark `Date` as the date table using `Date[Date]`.
6. Create each measure in `DAX_Measures.dax` using **Modeling > New measure**. Create measures one at a time (do not paste the whole file as one measure).
7. Import theme: **View > Themes > Browse for themes**, select `PowerBI_Theme.json`.
8. Build the report pages described below.

## Recommended report pages and visuals

### Page 1 — Executive Overview
- KPI cards: Total Revenue, Total Sales, Total Profit, Total Orders, Units Sold, Profit Margin %.
- Line chart: `Date[Year-Month]` by Total Revenue. Sort Year-Month ascending.
- Clustered bar chart: Product by Total Revenue (descending).
- Donut chart: Category by Total Revenue.
- Column chart: Region by Total Revenue.
- Slicers: Date, Region, Category, SalesChannel, CustomerSegment.

### Page 2 — Product Performance
- Bar chart: Product by Total Revenue; add Top N = 10 visual filter.
- Matrix: Category > Product rows; Total Revenue, Units Sold, Total Profit, Profit Margin % values.
- Scatter chart: Units Sold (X), Total Revenue (Y), Product details.
- Slicers: Category, Product, Region.

### Page 3 — Regional & Channel Analysis
- Map (optional): City / Region with Total Revenue; if map visuals are disabled, use a bar chart.
- Stacked column: Region by SalesChannel, values Total Revenue.
- Bar chart: Salesperson by Total Profit.
- Donut: SalesChannel by Total Orders.
- Slicers: Region, SalesChannel, CustomerSegment.

### Page 4 — Order Detail
- Table: OrderID, OrderDate, Product, Category, Region, SalesChannel, Quantity, Revenue, Profit.
- Slicers: OrderDate, Product, Region, Salesperson.
- Enable drill-through from Product and Region pages if desired.

## Suggested layout and formatting
- Canvas: 16:9 (Power BI page size 1280 × 720).
- Background: very light blue-gray; use white visual containers/cards.
- Header: dark navy title band, report title left, last refresh date right.
- KPI cards across the top; trend chart in the middle; category/region breakdown below.
- Use teal for revenue, green for profit, orange for discounts. Keep labels concise.
- Turn on visual interactions and use slicers in dropdown mode to save space.
- Format INR measures as currency (₹#,##0; negative values in brackets).
- Format margin and growth measures as percentages (0.0%).
- Sort `Date[Month]` by `Date[Month Number]`; use `Date[Year-Month]` for chronological trends.

## Data model
`Date[Date]` 1 → * `Sales[OrderDate]` (single-direction filter).

## Validation checks
- Total Orders should equal the distinct count of OrderID.
- Total Revenue should equal the sum of Sales[Revenue].
- Total Profit should equal the sum of Sales[Profit].
- Slicer selections should filter every applicable visual.
