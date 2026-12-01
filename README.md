# E-Commerce Fulfilment & Delivery Performance Analytics
![Power BI Dashboard](images/powerbi_dashboard.png)
An end-to-end Data Analytics project focused on understanding e-commerce order fulfilment, delivery performance, seller reliability, product category performance, and customer satisfaction using Python, SQL, PostgreSQL, and Power BI.

## Project Overview

This project analyzes the Brazilian E-Commerce Public Dataset by Olist to identify delivery delays, evaluate seller performance, understand customer satisfaction, and generate actionable business insights.

## Business Objectives

- Analyze overall e-commerce order performance.
- Measure on-time and late delivery rates.
- Identify sellers and product categories with higher delivery delays.
- Compare delivery performance across Brazilian states and cities.
- Understand the relationship between delivery delays and customer reviews.
- Build an interactive Power BI dashboard for business monitoring.

## Tech Stack

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** PostgreSQL
- **SQL:** Business analysis and KPI queries
- **Visualization:** Power BI
- **Environment:** Jupyter Notebook, VS Code

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders Analyzed | 96,470 |
| Late Orders | 7,826 |
| On-Time / Early Orders | 88,644 |
| Late Delivery Rate | 8.11% |
| On-Time Delivery Rate | 91.89% |
| Average Delivery Time | 12.56 days |

## Key Business Insights

- Approximately 8.11% of analyzed delivered orders were delayed.
- March 2018 recorded the highest monthly late delivery rate at 21.36%.
- Alagoas (AL) had the highest state-level late delivery rate at 23.93%.
- São Paulo (SP) recorded the highest volume of late deliveries.
- Late deliveries were associated with lower average customer review scores than on-time deliveries.
- Seller and product category performance varied significantly.

## Project Structure

```text
Ecommerce_Analytics_Project/
│
├── data/
│   └── raw/
│       └── Olist CSV datasets
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   └── sql/
│       └── 01_business_analysis.sql
│
├── Ecommerce_Fulfilment_Analysis.pbix
├── README.md
└── .gitignore
```

## Tools & Techniques

- Data loading and exploration
- Data cleaning and preprocessing
- Exploratory Data Analysis (EDA)
- SQL joins, aggregations, and business queries
- KPI calculations
- Interactive dashboard development

## Dashboard

The Power BI dashboard provides an overview of:

- Order and delivery KPIs
- Monthly order volume and revenue trends
- Seller late delivery performance
- Category-wise delivery performance
- State-wise and city-wise delivery performance
- Delivery status distribution
- Customer review score

## Dataset

**Source:** Olist Brazilian E-Commerce Public Dataset

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Dataset attribution: Olist Brazilian E-Commerce Public Dataset.

The dataset is distributed under the CC BY-NC-SA 4.0 licence. Please follow its attribution, non-commercial use, and share-alike requirements.

## Important Notes

- Delivery analysis includes delivered orders with valid actual and estimated delivery dates.
- Seller and category delivery metrics may attribute a delayed order to multiple sellers or categories when an order contains multiple sellers or product categories.
- Delivery delay and customer satisfaction results indicate associations, not proven causation.

## Author

Akshita Vijayvargiya

Data Analytics Project | Python | SQL | PostgreSQL | Power BI