# Original notebook annotations

# Uploading and Preparing data

# **Data cleaning**

First we start with missing values then we figure out the merge


We filled the numerical missing values in products using KNN imput and the qualitative values with mode before merging

We Will leave the missing valued because it exist due to that the order was canceled, unavailable, invoiced, or still in processing/shipping, so that step never happened yet

Dropping the review comment title and comment message since most of their data is missing

 **Merging**

**Missing values**

# **EDA**


Feature engneering

`Data distribution`

The histogram displays extreme right skewness, suggesting potential outliers that are confirmed by the box plot.  

`Category and products `

`Payment & Checkout`

`Delivery Performance & Customer Satisfaction`

`Trends`

# **Insights**


* Revenue for January–August rose from about R$3.6M in 2017 to R$8.6M in 2018, up about 139%.

* Late delivery goes with bad reviews. 53% of late items got 1–2 stars, against 13% of early ones

* There is week positive realationship between payment installment and payment value as customer tend to increase payment installment for high value products

* There is positive realationship between product weight and the freight value as freight value tend to increase as product weight increases


