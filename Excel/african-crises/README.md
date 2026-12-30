# African Financial Crises

**Excel · Economics & financial risk**  
Historical macroeconomic analysis of crisis incidence, overlap, sovereign debt and regional vulnerability.

[🌐 Portfolio](<https://hazemhany77.github.io/Portfolio/cases/african-crises.html>) · [GitHub](<https://github.com/HazemHany77/Data-analysis-projects>)

## 📊 Dashboard / database design

### Overview

![Overview](screenshots/overview.png)

### Crisis dynamics

![Crisis dynamics](screenshots/crisis-dynamics.png)

### Original insights

![Original insights](screenshots/insights.png)

## 🛠 Tools & workflow

- Power Query: cast numeric and categorical columns, add a 1-based row index and reorder fields.
- Convert banking crisis to binary (0 for no_crisis; otherwise 1); recode currency crisis value 2 as 1.
- Group countries into North, West, Central, East and Southern Africa; round annual CPI inflation to two decimals.
- Create historical period bins (1860–1894, then 30-year intervals beginning in 1895).
- Excel dashboard: PivotTables, PivotCharts, geographic map, slicers and crisis-rate measures.

## When and Who Has Crises?

- 1985-2014 was the worst period for all four crisis types.
- Central Africa experiences the highest systemic crisis incidence across all regions, reflecting acute structural and financial sector vulnerability.
- North Africa records the highest GDP-weighted default impact across the region, driven by elevated foreign debt levels and heavier sovereign borrowing .

## Crisis Spillover & Contagion

- When an external debt default occurs, the domestic debt default rate jumps from 0.11% to 25.31% (+25.20 pp)—showing that sovereign defaults rarely stay isolated to foreign debt alone.
- 92.68% of systemic crises occur alongside a banking crisis (versus only 7.32% without one)—showing that banking sector instability is the primary driver of broader systemic collapses period .
- Weaker local currencies (higher USD exchange rates) correlate strongly with external debt defaults—especially past ~350, where defaults dominate—driving the average GDP-weighted default impact from 0.00% to 4.19%.

## Why crises Happens?

- Sovereign defaults jumped from 0% to 19.71% (external) and 5.11% (domestic), while systemic crises rose from 0.42% to 9.85%. This is typical in economics as newly independent nations borrow independently while building domestic financial  systems.
- During a currency crisis, inflation crises surge from 7.80% to 47.79% (+39.99 pp, ~6.1× higher) and banking crises jump from 7.04% to 21.32% (+14.28 pp, ~3× higher)—and vice versa, as inflation spikes and banking failures frequently trigger currency crises, creating a reinforcing cycle.

## Read with care

- These are patterns, not proof that one crisis causes another  (correlation not causation)
- Countries cover different numbers of years, so rates are used instead of counts.
- The change after independence may also reflect the time period.
- The text shows all countries and all years.

## Interpretation notes

- The original workbook’s explanatory language is retained above; associations alone cannot establish drivers or causal mechanisms. Exchange-rate levels are not directly comparable across currencies without normalization.

## 📁 Project files

- [Original Excel workbook](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Excel/african-crises/African%20Financial%20Crises.xlsx)
- [Extracted Power Query M](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Excel/african-crises/PowerQuery.m)

