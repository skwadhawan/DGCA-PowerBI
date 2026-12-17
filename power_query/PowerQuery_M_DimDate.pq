// =========================================================================
// POWER QUERY (M) — DYNAMIC DATE TABLE & DATA TYPE HYGIENE
// Optional: Paste into Power BI -> Transform Data -> New Blank Query -> Advanced Editor
// if you want to regenerate Dim_Date dynamically from Fact_Airport_Flights.
// =========================================================================

let
    StartDate = #date(2024, 1, 1),
    EndDate = #date(2025, 12, 31),
    MonthCount = (Date.Year(EndDate) - Date.Year(StartDate)) * 12 + (Date.Month(EndDate) - Date.Month(StartDate)) + 1,
    MonthList = List.Generate(
        () => 0,
        each _ < MonthCount,
        each _ + 1,
        each Date.AddMonths(StartDate, _)
    ),
    ToTable = Table.FromList(MonthList, Splitter.SplitByNothing(), {"Date"}, null, ExtraValues.Error),
    ChangedType = Table.TransformColumnTypes(ToTable, {{"Date", type date}}),
    AddYear = Table.AddColumn(ChangedType, "Year", each Date.Year([Date]), Int64.Type),
    AddMonthNum = Table.AddColumn(AddYear, "Month_Num", each Date.Month([Date]), Int64.Type),
    AddMonthShort = Table.AddColumn(AddMonthNum, "Month_Short", each Date.ToText([Date], "MMM"), type text),
    AddQuarter = Table.AddColumn(AddMonthShort, "Quarter", each "Q" & Number.ToText(Date.QuarterOfYear([Date])), type text),
    AddSeason = Table.AddColumn(AddQuarter, "Season", each
        if List.Contains({12, 1, 2}, [Month_Num]) then "Winter / Fog"
        else if List.Contains({3, 4, 5, 6}, [Month_Num]) then "Summer Peak"
        else if List.Contains({7, 8, 9}, [Month_Num]) then "Monsoon"
        else "Festive Peak", type text),
    AddIndianFY = Table.AddColumn(AddSeason, "Indian_FY", each
        "FY" & Text.End(Number.ToText(if [Month_Num] >= 4 then [Year] + 1 else [Year]), 2), type text)
in
    AddIndianFY
