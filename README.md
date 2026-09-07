# Banking Customer Churn Analysis

## About the Project

This project analyzes customer churn in a banking dataset.

The goal is to understand **which types of customers are more likely to leave the bank** and identify areas where the bank can improve customer retention.

## Dataset

The dataset contains **10,000 customer records** with information such as:

* Age
* Gender
* Geography
* Credit Score
* Balance
* Number of Products
* Active Member Status
* Churn Status

## Tools Used

* Python
* Pandas
* SQL / MySQL
* Power BI
* DAX

## What I Did

* Cleaned and checked the customer data using Python.
* Removed duplicate customer records.
* Used SQL to analyze customer churn.
* Compared churn across different customer groups.
* Created a Power BI dashboard to show the results.

## Key Findings

* Total customers: **10,000**
* Churned customers: **2,038**
* Overall churn rate: **20.38%**
* Germany had a higher churn rate than France and Spain.
* Inactive customers had a higher churn rate than active customers.
* Customers aged **51–60** had a high churn rate.
* Inactive customers aged **51–60** had the highest observed churn rate, around **85.7%**.
* Customers with **3 products** also showed a high churn rate.

## Dashboard

The Power BI dashboard shows:

* Total customers
* Churned customers
* Overall churn rate
* Churn by geography
* Churn by age
* Churn by gender
* Churn by activity status
* Churn by number of products
* Age and activity analysis

![Banking Customer Churn Dashboard](Dashboard.png)

## Recommendations

- Focus on inactive customers, especially those aged 51–60.
- Investigate the high churn rate among customers in Germany.
- Understand why customers with 3 products have a high churn rate.
- Improve customer engagement and retention strategies for high-risk customer groups.

## Project Files

* `Bank_Customer_Churn_Analysis.ipynb` — Python analysis
* `Bank_customer_churn.sql` — SQL queries
* `Banking customer churn analysis.pbix` — Power BI dashboard
* `Dashboard.png` — Dashboard image
* `dataset_raw.csv` — Dataset

## Conclusion

This project helped me understand customer churn using **Python, SQL, and Power BI** and identify customer groups that may need more attention for customer retention.
