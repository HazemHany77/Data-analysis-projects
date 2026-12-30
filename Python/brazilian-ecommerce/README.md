# Brazilian E-commerce Analysis

**Python · Retail & logistics analytics**

Exploratory analysis of the Brazilian Olist e-commerce dataset, integrating orders, items, products, payments, reviews, sellers, customers, geolocation and category translations.

[🌐 Portfolio case study](https://hazemhany77.github.io/Portfolio/cases/brazilian-ecommerce.html) · [Explore saved visualizations](https://hazemhany77.github.io/Portfolio/project.html?project=brazilian-ecommerce)

## Original visualizations

[![Revenue location map](screenshots/revenue-map.png)](https://hazemhany77.github.io/Portfolio/project.html?project=brazilian-ecommerce#chart-title-6)

[Open the interactive revenue map](https://hazemhany77.github.io/Portfolio/project.html?project=brazilian-ecommerce#chart-title-6)

![Delivery, review and payment distributions](screenshots/preview.png)

## Tools & methodology

- Python, Pandas, NumPy, Matplotlib, Seaborn, Plotly, scikit-learn and KaggleHub.
- KNN imputation for numerical product data and mode imputation for categorical product data; preserve missing shipment dates when the relevant step has not happened.
- Aggregate payments, reviews and ZIP-code geolocation before merging; join the underlying Olist tables.
- Feature engineering: actual delivery days, difference from expected delivery, delivery and review status, freight-to-price ratio, and revenue (item price plus freight).
- Analyze distributions, outliers, geographic revenue, product categories, payments, logistics, reviews and time trends.

## Original notebook findings

- The author reports January–August revenue of approximately R$3.6M in 2017 and R$8.6M in 2018 (about 139% growth).
- Late deliveries are associated with poor ratings: 53.36% of late items have 1–2 stars versus 12.78% of early items.
- The notebook identifies a weak positive association between payment value and installment count.
- Product weight and freight value are positively associated.

These are descriptive findings rather than causal estimates. Revenue is defined as item price plus freight. The original exported Plotly revenue map is now available in the interactive viewer and as a JSON file. The plot includes 112,321 geocoded rows; 302 rows without valid coordinates remain in the original JSON but cannot be plotted. Three other large scatter plots remain hidden in the Colab notebook export.

## Project files

- [Original Jupyter notebook](Brazilian%20E-commerce.ipynb) — full source code and saved notebook outputs.
- [Original exported Plotly map JSON](brazil_revenue_map.json)
- [Original notebook annotations](Notebook-notes.md)
- [Interactive visualizations](https://hazemhany77.github.io/Portfolio/project.html?project=brazilian-ecommerce)
- [Original Olist public dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

To reproduce, run the notebook in Jupyter or Colab with its dependencies and execute the KaggleHub data-loading cells.
