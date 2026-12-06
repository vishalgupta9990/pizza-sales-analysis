# 🍕 Pizza Sales Analysis | PostgreSQL & Power BI

An end-to-end data analytics project exploring pizza sales performance using **PostgreSQL** for SQL analysis and **Power BI** for interactive dashboard development.

The project analyzes sales transactions to identify revenue trends, customer ordering patterns, category and size performance, and the best- and worst-selling pizzas.

---

## 📌 Project Overview

The objective of this project is to analyze pizza sales data and turn raw transaction records into useful business insights.

The analysis focuses on:

- Tracking key sales performance indicators (KPIs)
- Identifying daily and monthly order trends
- Understanding revenue contribution by pizza category and size
- Finding the best- and worst-selling pizzas
- Highlighting patterns that can support sales and menu decisions

## 🧰 Tools & Technologies

- **PostgreSQL** – querying and analyzing the sales dataset
- **pgAdmin 4** – PostgreSQL database management and query execution
- **Power BI Desktop** – interactive dashboard development
- **DAX** – measures and calculated columns
- **CSV** – source dataset

## 📂 Project Files

```text
pizza-sales-analysis/
│
├── README.md
├── PIZZA_SALES_POSTGRESQL_QUERIES.sql
├── pizza_sales.csv
├── pizza_sales_analysis.pbix
├── dashboard_home.png
└── dashboard_best_worst.png
```

## 📊 Dataset

The dataset contains **48,620 records** representing pizza order line items.

The analysis uses fields such as:

- `order_id`
- `order_date`
- `pizza_name`
- `pizza_category`
- `pizza_size`
- `quantity`
- `total_price`

> Note: 48,620 refers to records/line items in the dataset, not the number of distinct orders.

## 🔎 SQL Analysis

The dataset was queried using **PostgreSQL in pgAdmin 4**.

The SQL analysis covers:

- Total revenue
- Average order value
- Total pizzas sold
- Total distinct orders
- Average pizzas per order
- Daily and monthly order trends
- Revenue contribution by pizza category
- Revenue contribution by pizza size
- Top 5 and bottom 5 pizzas by revenue
- Top 5 and bottom 5 pizzas by quantity sold
- Top 5 and bottom 5 pizzas by number of orders

### SQL Concepts Used

- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`
- Aggregate functions: `SUM()`, `COUNT()`
- `COUNT(DISTINCT ...)`
- Subqueries
- `CASE` expressions
- Type casting
- Date and time functions such as `EXTRACT()` and `TO_CHAR()`
- `LIMIT`

The complete SQL script is available here:

**[PIZZA_SALES_POSTGRESQL_QUERIES.sql](PIZZA_SALES_POSTGRESQL_QUERIES.sql)**

## 📈 Power BI Dashboard

The Power BI report contains two pages to explore overall sales performance and product-level performance.

### Page 1: Home

This page presents the main KPIs, order trends, and sales breakdowns.

![Pizza Sales Dashboard - Home](dashboard_home.png)

### Page 2: Best & Worst Sellers

This page highlights the best- and worst-performing pizzas across key sales measures.

![Pizza Sales Dashboard - Best and Worst Sellers](dashboard_best_worst.png)

## 📌 Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | $817,860.05 |
| Total Orders | 21,350 |
| Total Pizzas Sold | 49,574 |
| Average Order Value | $38.31 |
| Average Pizzas Per Order | 2.32 |

## 💡 Key Insights

### Ordering Trends

- Friday recorded the highest number of orders, with **3,538**.
- Thursday followed with **3,239** orders.
- Sunday recorded **2,624** orders.
- July was the busiest month, with **1,935** orders.
- May recorded **1,853** orders, while October had the lowest monthly total at **1,646**.

### Category Performance

- The **Classic** category generated the highest revenue, contributing **26.91%** or **$220,053.10**.
- Classic pizzas accounted for **14,888 pizzas sold**.
- Supreme, Chicken, and Veggie categories contributed 25.46%, 23.96%, and 23.68% of revenue respectively.

### Size Performance

- **Large** pizzas generated the highest revenue, contributing **45.89%** or **$375,318.70**.
- Medium pizzas contributed **30.49%**.
- Small pizzas contributed **21.77%**.

### Product Performance

- **Thai Chicken** generated the highest revenue at **$43,434.25**.
- **Classic Deluxe** recorded the highest quantity sold, with **2,453 pizzas**, and the highest number of orders, with **2,329**.
- **Brie Carre** generated the lowest revenue at **$11,588.50**, with **490 pizzas sold** and **480 orders**.

## 🧠 Business Recommendations

Based on the findings, the business could consider:

- Reviewing staffing and preparation capacity around busier ordering days, particularly Friday and Thursday.
- Planning inventory and promotional activity ahead of high-demand months such as July.
- Reviewing the performance of the Classic category and considering ways to maintain its strong sales.
- Giving greater visibility to popular products such as Thai Chicken and Classic Deluxe.
- Reviewing the pricing, promotion, and customer response for lower-performing products before making menu changes.

These are recommendations based on the observed sales patterns; further customer and cost data would help validate specific business decisions.

## 🎯 Conclusion

This project demonstrates an end-to-end data analysis workflow using PostgreSQL and Power BI. SQL was used to calculate KPIs and investigate sales patterns, while Power BI was used to present the findings through an interactive, multi-page dashboard.

The analysis identified differences in ordering patterns, category and size performance, and individual pizza sales, providing a clearer view of the factors contributing to overall sales performance.

---

**Project Focus:** Data Analysis | SQL | PostgreSQL | Power BI | DAX | Business Insights

