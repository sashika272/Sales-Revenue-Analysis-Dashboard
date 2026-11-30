// Power Query M — CSV import
// In Power BI Desktop: Home > Transform data > New Source > Blank Query > Advanced Editor.
// Update the file path to the location where Sales_Data.csv is saved.
let
    Source = Csv.Document(
        File.Contents("C:\YOUR_FOLDER\Sales_Data.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(PromotedHeaders,{
        {"OrderID", type text}, {"OrderDate", type date}, {"ShipDate", type date},
        {"Product", type text}, {"Category", type text}, {"Region", type text},
        {"City", type text}, {"SalesChannel", type text}, {"CustomerSegment", type text},
        {"Salesperson", type text}, {"Quantity", Int64.Type}, {"UnitPrice", Currency.Type},
        {"DiscountPct", Percentage.Type}, {"UnitSellingPrice", Currency.Type},
        {"GrossSales", Currency.Type}, {"Revenue", Currency.Type},
        {"UnitCost", Currency.Type}, {"COGS", Currency.Type}, {"Profit", Currency.Type}
    })
in
    ChangedTypes
