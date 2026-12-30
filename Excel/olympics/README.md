# 120 Years of Olympic History

**Excel · Sports analytics**  
Athlete participation, medal performance, event evolution and global reach across Summer and Winter Games.

[🌐 Portfolio](<https://hazemhany77.github.io/Portfolio/cases/olympics.html>) · [GitHub](<https://github.com/HazemHany77/Data-analysis-projects>)

## 📊 Dashboard / database design

### Olympics dashboard

![Olympics dashboard](screenshots/dashboard.webp)

## 🛠 Tools & workflow

- 271,116 athlete-event records (15 columns), 1896–2016; one row represents an athlete’s event entry, not a unique athlete.
- Power Query: Olympics base converts NA to null and applies numerical types, creates a row identifier.
- Median 1–4 calculate progressively broader height/weight medians: sex + year + sport + event → sex + sport + event → sex + sport → sex.
- Median age 1–2 use sex + year + sport + event, then sex + sport. Olympics F left-joins the six lookup queries and preserves known original values first.
- Olympics Clean removes helper columns, sets whole-number types and orders records. Data Model/DAX, PivotTables, PivotCharts, slicers and descriptive statistics support the dashboard.
- Missing values before cleaning: height 60,171; weight 62,875; age 9,474. Saved cleaned output has no blank/NA measurements.

## Original workbook insights

- Women’s share of Summer Olympic athletes increased from 1.9% in 1900 to 23.1% in 1984 and 45.0% in 2016,  showing substantial progress toward balanced participation.
- Gender  performance | 	Women accounted for 47.9% of medal-winning athlete entries in the 2016 Summer Games,  compared with 45.0% of participating athletes.
- Global reach | 	Represented NOC codes increased from 12 in 1896 to 207 in 2016,  reflecting the Games’ expanding international reach.
- Participation  growth | 	Summer Olympic participation grew from 176 athletes in 1896 to 11,179 in 2016,  the highest participation recorded in this dataset.
- Sports evolution | 	Summer events expanded from 43 in 1896 to 306 in 2016.  Recorded sport categories increased from 9 to 34, using the dataset’s classification.
- Winter Olympics | 	Winter events increased from 17 in 1924 to 98 in 2014,  while women’s participation share rose from 4.2% to 40.1%.
- Country/team  performance | The United States leads with 5,219 athlete-medal records,  followed by the Soviet Union with 2,451 and Germany with 1,984.  Historical team labels are treated separately.
- Leading athletes	 | Michael Phelps leads with 28 medals: 23 gold, 3 silver and 2 bronze.  Larisa Latynina follows with 18, then Nikolay Andrianov with 15.
- The drop in athlete participation between 1992 and 1994 reflects a change in the Olympic schedule. Both the Summer and Winter Games took place in 1992, while only the Winter Games, which attract fewer participants, were held in 1994. From then onward, the two editions alternated every two years, creating the recurring peaks and dips in the chart. This pattern reflects differences between the editions rather than a sustained decline in participation.

## Limitations

- Imputed measurements are estimates, not recovered historical facts. The Table.Distinct step follows a unique row ID and does not demonstrate deduplication. Historical teams are treated separately; medal-winning entries are not necessarily unique medals.

## 📁 Project files

- [Power Query M (9 queries)](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Excel/olympics/PowerQuery.m)
- [Original documentation sheet](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Excel/olympics/Documentation.md)

## Explore

Original workbook is 52 MiB; the dashboard, actual query code and documentation are published here. The workbook itself is not linked until it can be uploaded.
