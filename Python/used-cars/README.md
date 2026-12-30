# Used Cars

**Python · Market analytics**  
Explores used vehicle prices, age, model, condition, mileage and other characteristics.

[🌐 Portfolio](<https://hazemhany77.github.io/Portfolio/cases/used-cars.html>) · [GitHub](<https://github.com/HazemHany77/Data-analysis-projects>)

## 🛠 Tools & workflow

- Data cleaning
- Outlier analysis
- Price analysis

## Original notebook annotations

- These columns were excluded as they either contained a high proportion of missing values or provided limited analytical value, making them less useful for generating reliable insights.
- To improve data quality and ensure more reliable analysis, extreme and non-representative entries were removed by filtering out unrealistic price values, excluding salvage and parts-only vehicles, and limiting odometer readings to a reasonable range, resulting in a cleaner dataset that better reflects typical market conditions.
- Missing values were handled using logical and data-driven approaches; for most variables, imputation was performed using the mode within relevant groups (groupby), while for others, rows with null values were removed when appropriate to maintain data integrity.
- The distribution is right-skewed, indicating the presence of potential outliers.
- The graph indicates the presence of outliers varying across the fuel type
- The analysis of price outliers indicates that a significant proportion of high-priced vehicles are American-made gasoline cars, accounting for approximately 75% of the observations. Furthermore, more than 90% of these vehicles are classified as being in good or excellent condition. This suggests that vehicle condition plays a crucial role in pricing behavior, as sellers tend to assign higher prices to cars that are well-maintained, particularly when they are American-made.
- # Insights  *   Prices show a slight positive trend with newer manufacturing years, but the relationship is not strongly linear  *   Vehicle condition is a key driver of price, with new, like new, and good condition cars achieving higher values   *   There is a moderate negative relationship, meaning as mileage increases, the car price tends to decrease noticeably  *   No single variable strongly explains price, highlighting that pricing is influenced by a combination of factors   *   Features such as model, condition, and usage collectively play a more important role than any individual attribute  *   Outliers exist in high-price ranges, likely driven by specific brands, models, or unique vehicle characteristics   *  Car price tends to increase as the number of cylinders increases.

## 📁 Project files

- [Original Jupyter notebook](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Python/Used%20cars.ipynb)
- [Full original notebook notes](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Python/used-cars/Notebook-notes.md)
- [Interactive analysis](https://hazemhany77.github.io/Portfolio/project.html?project=used-cars)

