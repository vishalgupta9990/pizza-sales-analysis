# Pizza Sales Analysis | SQL & Power BI

An end-to-end sales analysis project using **SQL** and **Power BI** to explore pizza sales performance, identify ordering patterns, and understand product-level revenue and demand.

The project analyses **48,620 order-line records** and presents the findings through SQL queries and an interactive, two-page Power BI dashboard.

## Dashboard Preview

### Page 1: Home (KPIs, Trends & Category Breakdown)

![Pizza Sales Dashboard Home](dashboard_home.png)

### Page 2: Best & Worst Sellers

![Best and Worst Selling Pizzas](dashboard_best_worst.png)

## Project Objectives

- Measure overall sales performance using key performance indicators (KPIs).
- Identify daily and monthly ordering patterns.
- Compare sales performance across pizza categories and sizes.
- Identify the best- and worst-performing pizzas by revenue, quantity sold, and orders.
- Present the analysis in an interactive Power BI dashboard.

## Tools and Technologies

| Tool | How it was used |
|---|---|
| SQL | Querying the sales data, aggregations, ranking, date-based analysis, and percentage calculations |
| Power BI | Building the interactive dashboard and visualising sales performance |
| DAX | Creating measures and calculated columns for KPI and time-based analysis |

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | **$817,860.05** |
| Total Orders | **21,350** |
| Total Pizzas Sold | **49,574** |
| Average Order Value (AOV) | **$38.31** |
| Average Pizzas per Order | **2.32** |

## Analysis and Key Findings

### 1. Ordering Trends

- **Friday** recorded the highest number of orders among the days highlighted in the analysis, with **3,538 orders**.
- Thursday followed with **3,239 orders**.
- The monthly analysis showed **July** as the busiest month, with **1,935 orders**, followed by May with **1,853 orders**.
- October recorded **1,646 orders** in the monthly analysis.

### 2. Category Performance

| Pizza Category | Share of Revenue |
|---|---:|
| Classic | 26.91% |
| Supreme | 25.46% |
| Chicken | 23.96% |
| Veggie | 23.68% |

The **Classic** category generated **$220,053.10** in revenue and accounted for **14,888 pizzas sold**, the largest revenue share among the categories.

### 3. Pizza Size Performance

- Large pizzas contributed **45.89%** of total revenue (**$375,318.70**).
- Medium pizzas contributed **30.49%**.
- Small pizzas contributed **21.77%**.

Large pizzas were the strongest revenue contributor among the sizes highlighted in the dashboard.

### 4. Best and Worst Selling Pizzas

- **Thai Chicken** generated the highest revenue, at **$43,434.25**.
- **Classic Deluxe** recorded the highest quantity sold, with **2,453 pizzas**, and the highest number of orders, with **2,329**.
- **Brie Carre** recorded the lowest revenue, at **$11,588.50**, with **490 pizzas sold** and **480 orders**.

## SQL Analysis

The SQL queries in this project cover:

- Total revenue, total orders, and total pizzas sold.
- Average order value and average pizzas per order.
- Daily and monthly order trends.
- Revenue and sales contribution by pizza category and size.
- Best- and worst-performing pizzas.
- Percentage-of-total calculations using subqueries.
- Ranking products using `TOP` and ordering logic.
- Date-based analysis using `DATENAME`.
- Distinct order counts and aggregate functions.

The complete query collection is available here: [Pizza Sales SQL Queries](PIZZA%20SALES%20SQL%20QUERIES.txt).

## Power BI Dashboard

The Power BI report contains two pages:

**1. Sales Overview**
- Displays the main sales KPIs.
- Shows order trends by day and month.
- Breaks down sales by pizza category and size.
- Includes slicers for interactive exploration.

**2. Best and Worst Sellers**
- Compares pizzas by revenue, quantity sold, and number of orders.
- Highlights the top- and bottom-performing products.

The report uses DAX measures and calculated columns, including order-day and month-name fields, to support the analysis.

## Business Takeaways

Based on the results in this dataset:

- Friday and July show relatively strong ordering activity in the periods analysed. These patterns could help the business review staffing and inventory planning.
- Classic pizzas and large pizzas contribute strongly to revenue, making them useful categories to monitor when planning promotions and product availability.
- Comparing revenue with quantity sold helps distinguish high-volume products from products that generate higher revenue.
- Lower-performing products, such as Brie Carre in this analysis, may be worth reviewing further alongside costs, margins, and customer preferences before making menu decisions.

These are potential actions suggested by the sales patterns, not proof of the causes behind customer behaviour.

## Repository Contents

| File | Description |
|---|---|
| `pizza_sales.csv` | Dataset used for the analysis |
| `PIZZA SALES SQL QUERIES.txt` | SQL queries used in the project |
| `pizza_sales_analysis.pbix` | Power BI report file |
| `dashboard_home.png` | Screenshot of the dashboard overview page |
| `dashboard_best_worst.png` | Screenshot of the best- and worst-sellers page |
| `README.md` | Project documentation |

## How to Explore the Project

1. Open `PIZZA SALES SQL QUERIES.txt` to review the SQL analysis.
2. Open `pizza_sales_analysis.pbix` in Power BI Desktop to explore the report.
3. Use the dashboard slicers and visuals to investigate sales trends and product performance.

## Conclusion

This project demonstrates how SQL can be used to analyse sales data and how Power BI can turn the results into an interactive report. It covers KPI analysis, time-based trends, category and size comparisons, and product performance to support data-driven business discussions.

---

**Project Focus:** Data Analysis | SQL | Power BI | DAX | Sales Analytics
