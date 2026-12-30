# U.S. Gun Violence Analysis (2013–2018)

**Excel · Public policy analytics**  
Aggregate public-safety reporting trends, demographic indicators and geographic and policy comparisons.

[🌐 Portfolio](<https://hazemhany77.github.io/Portfolio/cases/gun-violence.html>) · [GitHub](<https://github.com/HazemHany77/Data-analysis-projects>)

## 📊 Dashboard / database design

### Overview

![Overview](screenshots/overview.webp)

### Incident profile & demographics

![Incident profile & demographics](screenshots/demographics.webp)

### Policy & districts

![Policy & districts](screenshots/policy.webp)

## 🛠 Tools & workflow

- Power Query (three saved queries): Table1, Lat and long, Cong_district.
- Cast fields, assign a new incident index, standardize dates and field names, remove unused descriptive fields.
- Merge auxiliary geographic/district data to fill missing fields; standardize categorical values and retain Unknown where reporting is incomplete.
- Create participant presence flags by age group and gender, aggregate victim/suspect counts and classify incident categories.
- Excel PivotTables/PivotCharts, Data Model summaries, date filters, state and regional slicers, and map.

## Original workbook findings

- The states with the highest incident counts span both political parties. Seven voted Republican and three voted Democratic in the 2016 presidential election. Illinois, which recorded the most incidents, voted Democratic
- Illinois recorded the most gun-violence incidents, and population size is a key factor to account for. Nine of the ten states with the highest recorded incident counts were also the nine most populous U.S. states in 2017. Louisiana was the exception, appearing in the top ten with 4.68 million residents.
- Recorded incidents rose across the four full years, and deaths increased faster. From 2014 to 2017, recorded incidents increased 22.2%, from 47,356 to 57,889, while recorded deaths increased 28.9%, from 11,779 to 15,182.
- Adult and male participation were the most common recorded age and sex indicators. whether each incident involved an adult and whether it involved a male participant in separate fields. An incident can have both indicators even if they refer to different people.
- One firearm was the most common recorded count, and missing details limit the firearm analysis. Many records lacked information on firearm type or stolen status
- Chicago accounted for more than three-quarters of Illinois’s recorded injuries. Chicago represented 10,379 of 13,393 injuries (77.5%) recorded in Illinois. This concentration makes city- and county-level data more useful for deciding where to review trauma response and prevention needs within the state.
- Fatal and non-fatal shootings accounted for most recorded casualties. Incidents classified as Fatal Shooting accounted for 99.4% of recorded deaths, while those classified as Non-Fatal Shooting accounted for 83.8% of recorded injuries. Gang Involvement had the fewest recorded deaths and injuries among the data incident categories. This finding applies to records assigned that label. Gang-related incidents may also appear under other categories.
- Gang-involved gun violence is excessively concentrated in the West—a notable outlier considering many Western states hold A-grade (strict) gun law ratings.
- Even though the West Coast (especially California) is solidly Democratic with strict state-level gun laws, large urban centers still drive high counts of gang-related incidents—whereas the Republican-controlled South and Interior West tend to have higher overall gun incident volumes driven more by permissive carry laws and broader gun ownership rates.
- Permissive (F-grade) states record the highest total incident counts, aligning with expectations given their weaker firearm regulations.
- "Unknown" values reflect standard reporting limitations in real-world gun violence records, where firearm and stolen-status details are often undisclosed or pending investigation.

## Read with care

- These are aggregate descriptive findings. Full daily reporting begins January 2014; 2013 and 2018 are partial periods. Recorded counts depend on population, reporting coverage and classification. Law ratings, voting patterns and regional incidence do not establish causation; population-adjusted rates and confounders would be needed. The top-ten population comparison is the author’s claim and should be checked against population data before presentation as established fact.

## Explore

Public portfolio contains aggregate screenshots and original analysis only. The original 108 MiB workbook and incident-level data are not published.
