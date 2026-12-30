# Customer Behavior & Segmentation

**Python · Marketing analytics**  
Customer spending patterns, campaign response, purchase channels and RFM segmentation.

[🌐 Portfolio](<https://hazemhany77.github.io/Portfolio/cases/customer-behavior.html>) · [GitHub](<https://github.com/HazemHany77/Data-analysis-projects>)

## 📊 Customer Personality Analysis presentation

[![Original PowerPoint cover](screenshots/presentation-cover.png)](Customer%20Personality%20Analysis.pdf)

The original 23-slide presentation summarizes the dataset, spending patterns, campaign responsiveness, conversion, hypothesis testing, RFM segmentation and recommendations.

- [Read the complete presentation (PDF)](Customer%20Personality%20Analysis.pdf)
- [Download the original presentation (PowerPoint)](Customer%20Personality%20Analysis.pptx)

## 📈 Original notebook visualization

### Notebook visualization

![Notebook visualization](screenshots/preview.png)

## 🛠 Tools & workflow

- Data cleaning
- Feature engineering
- Hypothesis testing
- RFM segmentation

## Original notebook annotations

- From an initial glance at the data, we find that the most successful campaign so far is the last one, as it has the highest response rate. Also, most variable distributions are right-skewed, indicating the presence of outliers. In multivariate analysis, the choice between mean and median will be determined based on the distribution and characteristics of each variable, ensuring the most appropriate measure of central tendency is applied for accurate interpretation.
- The outliers in total spending are primarily observed within the “Married” and “Together” segments, indicating the presence of customers with unusually high spending behavior in these groups.
- The outliers in total purchases are primarily observed within the “Married” and “Together” segments, indicating the presence of customers with unusually high purchases behavior in these groups.
- The boxplot suggests that customers who responded to the campaign may have higher income levels compared to non-responders. A statistical test will be conducted to determine whether this observed difference is statistically significant.
- *   The highest median spending on wine is observed among couples with no children or at most one child, indicating that smaller households tend to spend more on wine. *   Customers with higher education levels—particularly those with PhD, Master’s, and Graduation degrees—demonstrate the highest overall spending on both wine and other product categories
- *   There is no single age group that consistently dominates spending; however, the early 20s and individuals in their 60s and 70s appear to show relatively higher spending patterns based on the visual analysis
- *   Customer Tenure (Year Joined): Customers who joined in 2012 (the oldest cohort) exhibit the highest spending levels, followed by those who joined in 2013, while customers who joined in 2014 show the lowest spending.
- *   Customers prefer in-store purchases the most, followed by web purchases, while catalog purchases are the least used channel.  *   This suggests that customers are more engaged with the physical store experience, with online shopping serving as a secondary but still important channel. In contrast, catalog purchasing appears to play a much smaller role in overall customer buying behavior.
- *   Overall, higher spending is associated with customers who have higher education levels, longer tenure, and smaller household sizes, particularly couples with no or few children. These customers tend to spend more on premium categories such as wine and meat products and show stronger engagement across purchasing channels, especially in-store, making them key targets for premium-focused marketing and retention strategies.
- *   Overall, higher campaign response rates are associated with customers who have higher education levels, longer tenure, and smaller household sizes. Segments such as divorced, widowed, and other customers show stronger engagement compared to married and together groups. *   Younger customers, particularly those in their late teens, 20s, and 30s, also tend to respond more. Additionally, customers with higher recency, frequency, and total spending scores, as well as higher conversion rates, demonstrate a significantly greater likelihood of responding, highlighting the importance of targeting active and high-value customer segments in marketing campaigns.
- There is a clear positive relationship between income and total spending, indicating that higher-income customers tend to spend more overall. However, the relationship is not perfectly linear, and a few extreme income outliers are present.
- There is a moderate negative relationship between the number of children and total spending, indicating that as the number of children increases, overall spending tends to decrease.
- There is a moderate positive relationship between the conversion rate and total spending, indicating that as the conversion rate increases, overall spending tends to decrease.
- There is a moderate negative relationship between the conversion rate and the number of children, indicating that as the number of children increases, the conversion rate tends to decrease.
- H0: There is no significant difference in the mean income between customers who responded to the campaign and those who did not.  H1: There is a significant difference in the mean income between customers who responded to the campaign and those who did not.
- `Reselt`     *   The p-value is extremely small (p < 0.05), therefore we reject the null hypothesis (H0). *   This indicates that there is a statistically significant difference in mean income between customers who responded to the campaign and those who did not.
- *   This suggests that higher-income customers are more likely to respond to marketing campaigns.
- *   Higher income is strongly associated with higher RFM scores, while larger family sizes tend to correlate with lower customer value.   *   The RFM analysis reveals several important patterns across customer segments. Customers with a no kids exhibit the highest average RFM by a significant margin, indicating that small households represent the most valuable segment, while customer value declines as family size increases. In terms of marital status, widowed customers and those classified under “Other” show the highest average RFM, suggesting stronger engagement and spending behavior within these groups.  *   Regarding education, customers with higher educational attainment—particularly PhD holders—demonstrate the highest RFM values, indicating a positive relationship between education level and customer value. Finally, the age analysis suggests that both younger customers (early 20s) and older customers (late 60s and 70s) can exhibit high RFM values.
- *   Overall, the analysis shows that high-value, highly engaged customers—characterized by higher income, education, and spending behavior—are significantly more likely to respond to marketing campaigns. These insights highlight the importance of targeted strategies focusing on customer quality rather than quantity.
- *   Focus on customers with high income, high spending, and strong RFM scores, as they are the most responsive and generate the highest revenue and prioritize smaller households (no or few children), as they demonstrate higher spending behavior, especially in premium categories.   *   Strengthen in-store and web channels, which drive the majority of purchases, while reassessing the effectiveness of catalog-based campaigns and direct marketing efforts toward highly educated customers (PhD, Master’s, and Graduation segments), as they show stronger engagement and higher overall spending.  *   Promote high-value products such as wine and meat, as they contribute significantly to overall spending and econsider campaign strategies for married customers and those living with a partner, as they tend to have lower response rates. More tailored messaging, family-oriented bundles, or value-driven promotions may improve their engagement.   *   Invest in retaining long-tenured customers, as they exhibit higher spending and response rates compared to newer customers.  *   Use the most successful campaign as a benchmark for future campaigns, since the latest campaign achieved the highest response rate. Its structure, message, timing, and targeting strategy should be studied and replicated where possible.

## 📁 Project files

- [Original Jupyter notebook](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Python/Customer%20behavior%20analysis.ipynb)
- [Full original notebook notes](https://github.com/HazemHany77/Data-analysis-projects/blob/main/Python/customer-behavior/Notebook-notes.md)
- [Interactive analysis](https://hazemhany77.github.io/Portfolio/project.html?project=customer-behavior)

