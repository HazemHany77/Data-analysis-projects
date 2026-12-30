section Section1;

shared Table1 = let
    Source = Excel.CurrentWorkbook(){[Name="Table1"]}[Content],
    #"Changed Type" = Table.TransformColumnTypes(Source,{{"case", Int64.Type}, {"cc3", type text}, {"country", type text}, {"year", Int64.Type}, {"systemic_crisis", Int64.Type}, {"exch_usd", type number}, {"domestic_debt_in_default", Int64.Type}, {"sovereign_external_debt_default", Int64.Type}, {"gdp_weighted_default", type number}, {"inflation_annual_cpi", type number}, {"independence", Int64.Type}, {"currency_crises", Int64.Type}, {"inflation_crises", Int64.Type}, {"banking_crisis", type text}}),
    #"Added Index" = Table.AddIndexColumn(#"Changed Type", "Index", 1, 1, Int64.Type),
    #"Renamed Columns" = Table.RenameColumns(#"Added Index",{{"Index", "Row index"}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns",{"Row index", "case", "cc3", "country", "year", "systemic_crisis", "exch_usd", "domestic_debt_in_default", "sovereign_external_debt_default", "gdp_weighted_default", "inflation_annual_cpi", "independence", "currency_crises", "inflation_crises", "banking_crisis"}),
    #"Added Custom" = Table.AddColumn(#"Reordered Columns", "Banking crisis binary", each if [banking_crisis] = "no_crisis" then 0 else 1),
    #"Added Custom1" = Table.AddColumn(#"Added Custom", "Country location", each if List.Contains({"Algeria", "Egypt", "Morocco", "Tunisia"}, [country]) then "North Africa"
else if List.Contains({"Ivory Coast", "Nigeria"}, [country]) then "West Africa"
else if [country] = "Central African Republic" then "Central Africa"
else if List.Contains({"Kenya", "Mauritius"}, [country]) then "East Africa"
else if List.Contains({"Angola", "South Africa", "Zambia", "Zimbabwe"}, [country]) then "Southern Africa"
else "Other"),
    #"Rounded Off" = Table.TransformColumns(#"Added Custom1",{{"inflation_annual_cpi", each Number.Round(_, 2), type number}}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Rounded Off",{{"Banking crisis binary", Int64.Type}, {"Country location", type text}}),
    #"Replaced Value" = Table.ReplaceValue(#"Changed Type1",2,1,Replacer.ReplaceValue,{"currency_crises"}),
    #"Added Custom2" = Table.AddColumn(#"Replaced Value", "Custom", each if [year] < 1895 then "1860-1894"
else
    let
        start = 1895 + 30 * Number.IntegerDivide([year] - 1895, 30)
    in
        Text.From(start) & "-" & Text.From(start + 29)),
    #"Renamed Columns1" = Table.RenameColumns(#"Added Custom2",{{"Custom", "Period"}})
in
    #"Renamed Columns1";