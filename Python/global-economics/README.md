# Global Economic Indicators

**Python · Economic analysis**  
A cross-country view of GDP, GNI, inflation, unemployment, fiscal balances and public revenue.

[🌐 Portfolio](<https://hazemhany77.github.io/Portfolio/cases/global-economics.html>) · [GitHub](<https://github.com/HazemHany77/Data-analysis-projects>)

## 📊 Dashboard / database design

### Notebook visualization

![Notebook visualization](screenshots/preview.png)

## 🛠 Tools & workflow

- Data cleaning
- Economic indicators
- Trend analysis
- Choropleth mapping

## Original notebook annotations

- To handle the missing values, we will apply several approaches. Variables such as GDP and GDP growth will be derived from one another, while any remaining missing values will be estimated through interpolation. Variables such as GNI and GDP per capita will also be imputed using interpolation. For the other percentage-based variables, missing values will be filled using the median calculated across years and the additional classifications that will be created.
- We'll notice that the data missing is from 2010 for all countries, so we can't extract growth from any previous year, but we'll update it with the next value
- The GDP and GDP growth have been solved. Now we are heading towards the GDP per capita. GDP per capita (yearly income) is calculated by dividing GDP by the population. But ever since we don't have it, we also use the interpolation approach.
- Hence, there are still missing values; it means there are countries that their whole GNI is missing. We will fill the rest with median across the year and the classes we created
- Now we head to the indicators for which we will need classification to calculate the median across these classifications. But first we will drop the Public Debt (% of GDP) and the real interest rate columns, because more than 50% of their values are missing, and imputing such a large share would likely reduce the reliability of the dataset.
- *   `Inflation by CPI` *   `Unemployment rate` *   `Infaltion GDP dflator` *   `Current acount balance` *   `Government expences` *   `Government revenue` *   `Tax revenue`
- Now we can see which country its balance run a deficit or surplice
- As we can see in the data, most variable their mean doesn't equal the median, inidcating extrem skewness and sure the presence of  outliers. Outliers means that we have devolping, emerging and devolped economics within the data.
- Monaco, Liechtenstein and Luxembourg are the richest countries in the world according to the per capita GDP
- Due to political and economic instability, and wars, countries like Syria, Sudan, Iran, Yemen, and Ukraine experienced a high inflation rate
- *   Global GDP and GDP per capita have steadily increased over the past 15 years, indicating overall economic growth and improving average income levels worldwide.  *   Asia and Europe together account for more than 75% of the global economy, making them the dominant players in global output.  *   Asian and African markets are growing faster than the U.S. and Europe. This is typical, as emerging markets tend to achieve higher growth rates compared to more mature economies.  *   There is a strong positive relationship between GDP and GNI — as economic output increases, national income tends to rise as well.   *   High inflation in many countries is often linked to wars and political instability, which disrupt economic activity and drive prices up.   *   There appears to be little to no clear relationship between inflation and unemployment in the data, suggesting the connection is not consistent across countries.  *   Fiscal balance and current account balance show a strong positive correlation, meaning countries tend to run similar patterns in both.  *   Most countries operate with fiscal deficits. The key issue is not the deficit itself, but its size and how it is financed.  *   Tax revenue is strongly correlated with government revenue, as it represents a major source of income for governments.

## 📁 Project files

- [Original Jupyter notebook](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Python/Global%20Economic%20indicators.ipynb)
- [Full original notebook notes](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Python/global-economics/Notebook-notes.md)
- [Interactive analysis](https://hazemhany77.github.io/Portfolio/project.html?project=global-economics)

