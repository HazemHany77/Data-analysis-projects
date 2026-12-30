# Original workbook documentation

PROJECT DOCUMENTATION

Project name | 120 years of Olympic history: athletes and results analysis

Prepared by | Hazem Hany Mohamed

Documentation updated | 28 October 2026

01  PROJECT OVERVIEW

Purpose | Analyze trends in Olympic participation and performance by gender, evaluate country and athlete achievements, and explore how sports and events have evolved over time.

Dataset and coverage | Athlete-event records covering the Summer and Winter Olympic Games from 1896 to 2016. The source and cleaned tables each contain 271,116 data records and 15 columns. Row 1 contains headers.

Unit of observation | Each row represents an athlete’s entry in an event at a particular Games. An athlete may appear in several events and editions. Rows are not unique athletes.

Tools and workflow | Excel Power Query prepares the data. The Data Model and DAX measures support PivotTables, PivotCharts and slicers. Statistics supplies descriptive checks.

Data flow | Project 2 / Table1 → Olympics base → grouped-median queries and Olympics F → Olympics Clean → Statistics and Pivot → Dashboard.

02  WORKSHEETS AND QUERY STRUCTURE

Project 2 | Original dataset in A1:O271117, stored as table Table1. Retains original athlete IDs and missing-value markers for comparison.

Olympics Clean | Final query output in A1:O271117, stored as table Olympics_Clean and loaded to the Data Model. Contains the new row index and completed numeric fields.

Statistics | Mean and median for age, height and weight, medal counts, and age quartiles and standard deviation. Its worksheet formulas use the cleaned table.

Pivot | Supporting summaries for gender, participation by Games, country/team medals, sport profiles, top athletes and dashboard KPI measures.

Dashboard | Interactive Olympic analysis with KPI cards, charts and slicers. Helper formulas in AE3:AE14 retrieve Data Model results using GETPIVOTDATA.

Documentation (2) | Project scope, reproducible cleaning steps, metric definitions, usage, validation and limitations.

Supporting queries | Olympics base prepares the source. Median 1–4 supply height/weight fallbacks. Median age 1–2 supply age fallbacks. Olympics F joins them. Olympics Clean selects the final fields.

03  MISSING-DATA INVESTIGATION

Alternative files reviewed | The project author searched other Kaggle and GitHub copies for the missing values. According to that review, the same gaps were present in the copies checked, so they did not resolve the missing measurements.

Olympedia approach | The author investigated scraping Olympedia to recover recorded values, but estimated about two days for the scraping process. That estimate is the author’s assessment, not a measured runtime for this workbook.

Decision and trade-off | Given the time required for external recovery, the author used a structured grouped-median approach. It uses comparable records before broader groups, while keeping available original values.

Meaning of filled values | Filled measurements are statistical estimates, not recovered historical facts. Grouping aims to improve relevance over one global median. Accuracy against the missing true values has not been established.

04  POWER QUERY CLEANING METHOD

1. Standardize missing values | In Olympics base, replace the text NA in Age, Height and Weight with an empty value, then convert these columns to whole-number types. The subsequent queries operate on nullable numeric values.

2. Add a new index | Create a whole-number Index starting at 1. Remove the original ID column and rename Index to ID. The cleaned ID identifies a row, not a person.

3. Duplicate-removal step | The query contains Table.Distinct after adding the unique index. Because each index is different, this step does not eliminate otherwise identical athlete-event records. Do not describe it as verified deduplication.

4. Most specific medians | Median 1 groups by Sex + Year + Sport + Event and calculates separate medians for Height and Weight from available numeric observations.

5. First fallback | Median 2 groups by Sex + Sport + Event, omitting Year. Use this broader group if the most specific group has no usable median.

6. Second fallback | Median 3 groups by Sex + Sport, omitting Event as well. It supplies another fallback for groups without measurements.

7. Broadest fallback | Median 4 groups only by Sex. This provides the final height/weight fallback when narrower groups have no usable median.

What “drop a column” means | Columns are progressively removed from the grouping keys to broaden the comparison group. Sex, Year, Sport and Event remain in the final dataset.

8. Join the median tables | Olympics F uses left outer joins on the corresponding grouping keys, expands the median fields and gives the helper columns shorter names.

9. Preserve known values | For Height, choose the first non-null value in this order: original Height, Median 1, Median 2, Median 3, Median 4. Apply the same rule independently to Weight.

10. Complete missing age | Median age 1 groups by Sex + Year + Sport + Event. Median age 2 groups by Sex + Sport. Choose original Age first, then the first usable age median.

11. Finalize columns | Remove median helper columns and replace the original Age, Height and Weight columns with their completed versions. Rename final columns, reorder fields and sort by the new ID.

12. Set final data types | Final Height, Weight and Age are whole numbers. Conversion can round fractional medians. The final output retains 15 fields and keeps Medal = NA for non-medal records.

Before / after missingness | Source gaps: Height 60,171; Weight 62,875; Age 9,474. The saved cleaned output has no blank or NA entries in these fields. Both tables retain 271,116 records.

Why use the median? | The median is less sensitive to extreme measurements than the mean. Sport, event, sex and year provide context for comparable measurements. Broader fallback groups trade specificity for coverage.