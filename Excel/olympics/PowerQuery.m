section Section1;

shared #"Olympics base" = let
    Source = Excel.CurrentWorkbook(){[Name="Table1"]}[Content],
    #"Replaced Value" = Table.ReplaceValue(Source,"NA","",Replacer.ReplaceValue,{"Age", "Height", "Weight"}),
    #"Changed Type" = Table.TransformColumnTypes(#"Replaced Value",{{"Age", Int64.Type}, {"Height", Int64.Type}, {"Weight", Int64.Type}}),
    #"Added Index" = Table.AddIndexColumn(#"Changed Type", "Index", 1, 1, Int64.Type),
    #"Reordered Columns" = Table.ReorderColumns(#"Added Index",{"Index", "ID", "Name", "Sex", "Age", "Height", "Weight", "Team", "NOC", "Games", "Year", "Season", "City", "Sport", "Event", "Medal"}),
    #"Removed Columns" = Table.RemoveColumns(#"Reordered Columns",{"ID"}),
    #"Removed Duplicates" = Table.Distinct(#"Removed Columns"),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Duplicates",{{"Index", "ID"}})
in
    #"Renamed Columns";

shared #"Median 1" = let
    Source = #"Olympics base",
    #"Grouped Rows" = Table.Group(Source, {"Sex", "Year", "Sport", "Event"}, {{"Median Height", each List.Median([Height]), type nullable number}, {"Median Weight", each List.Median([Weight]), type nullable number}})
in
    #"Grouped Rows";

shared #"Median 2" = let
    Source = #"Olympics base",
    #"Grouped Rows" = Table.Group(Source, {"Sex", "Sport", "Event"}, {{"Median H", each List.Median([Height]), type nullable number}, {"Median W", each List.Median([Weight]), type nullable number}})
in
    #"Grouped Rows";

shared #"Median 3" = let
    Source = #"Olympics base",
    #"Grouped Rows" = Table.Group(Source, {"Sex", "Sport"}, {{"Median H", each List.Median([Height]), type nullable number}, {"Median W", each List.Median([Weight]), type nullable number}})
in
    #"Grouped Rows";

shared #"Median 4" = let
    Source = #"Olympics base",
    #"Grouped Rows" = Table.Group(Source, {"Sex"}, {{"Median H", each List.Median([Height]), type nullable number}, {"Median W", each List.Median([Weight]), type nullable number}})
in
    #"Grouped Rows";

shared #"Median age 1" = let
    Source = #"Olympics base",
    #"Grouped Rows" = Table.Group(Source, {"Sex", "Year", "Sport", "Event"}, {{"Median age 1", each List.Median([Age]), type nullable number}})
in
    #"Grouped Rows";

shared #"Median age 2" = let
    Source = #"Olympics base",
    #"Grouped Rows" = Table.Group(Source, {"Sex", "Sport"}, {{"Median age 2", each List.Median([Age]), type nullable number}})
in
    #"Grouped Rows";

shared #"Olympics F" = let
    Source = #"Olympics base",
    #"Merged Queries" = Table.NestedJoin(Source, {"Sex", "Year", "Sport", "Event"}, #"Median 1", {"Sex", "Year", "Sport", "Event"}, "Median 1", JoinKind.LeftOuter),
    #"Expanded Median 1" = Table.ExpandTableColumn(#"Merged Queries", "Median 1", {"Median Height", "Median Weight"}, {"Median 1.Median Height", "Median 1.Median Weight"}),
    #"Renamed Columns" = Table.RenameColumns(#"Expanded Median 1",{{"Median 1.Median Height", "M 1 H"}, {"Median 1.Median Weight", "M 1 W"}}),
    #"Merged Queries1" = Table.NestedJoin(#"Renamed Columns", {"Sex", "Sport", "Event"}, #"Median 2", {"Sex", "Sport", "Event"}, "Median 2", JoinKind.LeftOuter),
    #"Expanded Median 2" = Table.ExpandTableColumn(#"Merged Queries1", "Median 2", {"Median H", "Median W"}, {"Median 2.Median H", "Median 2.Median W"}),
    #"Renamed Columns1" = Table.RenameColumns(#"Expanded Median 2",{{"Median 2.Median H", "M 2 H"}, {"Median 2.Median W", "M 2 W"}}),
    #"Merged Queries2" = Table.NestedJoin(#"Renamed Columns1", {"Sex", "Sport"}, #"Median 3", {"Sex", "Sport"}, "Median 3", JoinKind.LeftOuter),
    #"Expanded Median 3" = Table.ExpandTableColumn(#"Merged Queries2", "Median 3", {"Median H", "Median W"}, {"Median 3.Median H", "Median 3.Median W"}),
    #"Renamed Columns2" = Table.RenameColumns(#"Expanded Median 3",{{"Median 3.Median H", "M 3 H"}, {"Median 3.Median W", "M 3 W"}}),
    #"Merged Queries3" = Table.NestedJoin(#"Renamed Columns2", {"Sex"}, #"Median 4", {"Sex"}, "Median 4", JoinKind.LeftOuter),
    #"Expanded Median 4" = Table.ExpandTableColumn(#"Merged Queries3", "Median 4", {"Median H", "Median W"}, {"Median 4.Median H", "Median 4.Median W"}),
    #"Renamed Columns3" = Table.RenameColumns(#"Expanded Median 4",{{"Median 4.Median H", "M 4 H"}, {"Median 4.Median W", "M 4 w"}}),
    #"Added Custom" = Table.AddColumn(#"Renamed Columns3", "Final Height", each List.First(List.RemoveNulls({[Height],[M 1 H],[M 2 H],[M 3 H],[M 4 H]}),null
)),
    #"Added Custom1" = Table.AddColumn(#"Added Custom", "Final Weight", each List.First(List.RemoveNulls({[Weight],[M 1 W],[M 2 W],[M 3 W],[M 4 W]}),null
)),
    #"Changed Type" = Table.TransformColumnTypes(#"Added Custom1",{{"Final Weight", Int64.Type}, {"Final Height", Int64.Type}}),
    #"Removed Columns" = Table.RemoveColumns(#"Changed Type",{"Final Weight"}),
    #"Renamed Columns4" = Table.RenameColumns(#"Removed Columns",{{"M 4 w", "M 4 W"}}),
    #"Added Custom2" = Table.AddColumn(#"Renamed Columns4", "Final Weight", each List.First(List.RemoveNulls({[Weight],[M 1 W],[M 2 W],[M 3 W],[M 4 W]}),null
)),
    #"Changed Type1" = Table.TransformColumnTypes(#"Added Custom2",{{"Final Weight", Int64.Type}}),
    #"Merged Queries4" = Table.NestedJoin(#"Changed Type1", {"Sex", "Year", "Sport", "Event"}, #"Median age 1", {"Sex", "Year", "Sport", "Event"}, "Median age 1", JoinKind.LeftOuter),
    #"Expanded Median age 1" = Table.ExpandTableColumn(#"Merged Queries4", "Median age 1", {"Median age 1"}, {"Median age 1.Median age 1"}),
    #"Renamed Columns5" = Table.RenameColumns(#"Expanded Median age 1",{{"Median age 1.Median age 1", "M age 1"}}),
    #"Merged Queries5" = Table.NestedJoin(#"Renamed Columns5", {"Sex", "Sport"}, #"Median age 2", {"Sex", "Sport"}, "Median age 2", JoinKind.LeftOuter),
    #"Expanded Median age 2" = Table.ExpandTableColumn(#"Merged Queries5", "Median age 2", {"Median age 2"}, {"Median age 2.Median age 2"}),
    #"Renamed Columns6" = Table.RenameColumns(#"Expanded Median age 2",{{"Median age 2.Median age 2", "M age 2"}}),
    #"Added Custom3" = Table.AddColumn(#"Renamed Columns6", "Final Weight.1", each List.First(List.RemoveNulls({[Age],[M age 1],[M age 2]}) ,null
)),
    #"Renamed Columns7" = Table.RenameColumns(#"Added Custom3",{{"Final Weight.1", "Final age"}})
in
    #"Renamed Columns7";

shared #"Olympics Clean" = let
    Source = #"Olympics F",
    #"Removed Columns" = Table.RemoveColumns(Source,{"M age 2", "M age 1", "M 4 W", "M 4 H", "M 3 W", "M 3 H", "M 2 W", "M 2 H", "M 1 W", "M 1 H"}),
    #"Reordered Columns" = Table.ReorderColumns(#"Removed Columns",{"ID", "Name", "Sex", "Team", "NOC", "Games", "Year", "Season", "City", "Event", "Medal", "Sport", "Height", "Final Height", "Weight", "Final Weight", "Age", "Final age"}),
    #"Sorted Rows" = Table.Sort(#"Reordered Columns",{{"ID", Order.Ascending}}),
    #"Removed Columns1" = Table.RemoveColumns(#"Sorted Rows",{"Age", "Height", "Weight"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns1",{{"Final Weight", "Weight"}, {"Final Height", "Height"}, {"Final age", "Age"}}),
    #"Changed Type" = Table.TransformColumnTypes(#"Renamed Columns",{{"Age", Int64.Type}})
in
    #"Changed Type";