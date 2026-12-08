# Banking Customer Churn Analysis

## About the Project

This project looks at customer data from a bank to understand **which customers are more likely to leave the bank** (customer churn) and how the bank can keep more customers.

## Dataset

The dataset contains **10,000 customer records** with details such as:

- Age
- Gender
- Country (Geography)
- Credit Score
- Account Balance
- Number of Products
- Active Member Status
- Churn Status (Left or Stayed)

## Tools Used

- Python
- MySQL
- Power BI
- DAX

## What I Did

- Checked and cleaned the customer data using Python.
- Removed duplicate customer records.
- Used MySQL to query and compare churn across different customer groups.
- Built an interactive Power BI dashboard to show the key findings.

## Key Findings

- **Total Customers:** 10,000
- **Churned Customers:** 2,038
- **Overall Churn Rate:** 20.38%
- **Location:** Germany had a higher churn rate than France and Spain.
- **Activity Status:** Inactive members left the bank more often than active members.
- **Age Group:** Customers aged **51–60** had a high churn rate, with inactive customers in this age group reaching around **85.7%**.
- **Product Count:** Customers holding **3 products** also showed a high churn rate.

## Dashboard

The Power BI dashboard tracks:

- Total customers, churned customers, and overall churn rate
- Churn by country, age group, and gender
- Churn by active status and number of products
- Combined age and activity status breakdown

![Banking Customer Churn Dashboard](Bank_Dashboard.png)

## Business Recommendations

- Reach out to inactive customers early, especially those aged 51–60, to improve engagement.
- Review customer feedback in Germany to understand why more customers are leaving there.
- Check the experience for customers with 3 products to reduce churn in that group.

## Project Files

- `Bank_Customer_Churn_Analysis.ipynb` — Python data cleaning and exploration
- `Bank_customer_churn.sql` — MySQL queries
- `Banking customer churn analysis.pbix` — Power BI dashboard file
- `Dashboard.png` — Dashboard screenshot
- `dataset_raw.csv` — Raw dataset

## Summary

This project used **Python, MySQL, and Power BI** to find clear patterns in banking customer churn and highlight which customer groups need better retention efforts.
