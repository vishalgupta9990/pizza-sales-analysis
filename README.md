# 🍕 Pizza Sales Analysis | Power BI & SQL

An end-to-end sales performance analysis of a pizza restaurant across **2015** (`48,620` order line items), combining **SQL** for KPI validation and **Power BI** for interactive executive reporting.

---

## 📊 Dashboard Preview

### Page 1: Home (KPIs, Trends & Category Breakdown)
![Home Dashboard](dashboard_home.png)

### Page 2: Best & Worst Sellers
![Best and Worst Sellers](dashboard_best_worst.png)

---

## 🎯 Project Objectives
- Track core revenue, order volume, and basket-size KPIs across the full year.
- Identify peak ordering days and seasonal monthly demand patterns.
- Evaluate revenue and unit contribution by **Pizza Category** and **Pizza Size**.
- Pinpoint top-performing and underperforming menu items across **Revenue**, **Quantity Sold**, and **Total Orders** to guide menu and inventory decisions.

---

## 🧮 Key Performance Indicators (KPIs)

| Metric | Value | Definition / DAX Logic |
| :--- | :--- | :--- |
| **Total Revenue** | **$817,860.05** | `SUM(pizza_sales[total_price])` |
| **Total Orders** | **21,350** | `DISTINCTCOUNT(pizza_sales[order_id])` |
| **Total Pizzas Sold** | **49,574** | `SUM(pizza_sales[quantity])` |
| **Average Order Value (AOV)** | **$38.31** | `[Total Revenue] / [Total orders]` |
| **Average Pizzas Per Order** | **2.32** | `[Total_Pizza_Sold] / [Total orders]` |

---

## 🔍 Key Analytical Findings
- **Peak Ordering Days & Months:** Orders peak on **Fridays (`3,538` orders)** and **Thursdays (`3,239` orders)**, while **Sundays (`2,624`)** see the lowest volume. Monthly orders peak in **July (`1,935`)** and **May (`1,853`)**, dipping in **October (`1,646`)**.
- **Category Performance:** **Classic** leads both revenue (**26.91%**, `$220,053.10`) and volume (**14,888** pizzas sold), followed by **Supreme (`25.46%`)**, **Chicken (`23.96%`)**, and **Veggie (`23.68%`)**.
- **Size Preference:** **Large (`L`)** pizzas generate **45.89%** (`$375,318.70`) of total revenue, followed by **Medium (`M`)** at **30.49%** and **Small (`S`)** at **21.77%**.
- **Best Sellers:** **The Thai Chicken Pizza** generates the highest revenue (**$43,434.25**), while **The Classic Deluxe Pizza** leads in both quantity sold (**2,453** units) and order frequency (**2,329** orders).
- **Underperformers:** **The Brie Carre Pizza** ranks lowest across all three metrics—**$11,588.50** in revenue, **490** units sold, and **480** total orders.

---

## 🛠️ Tools & Techniques Used
- **Power BI Desktop:** Data modeling, custom **DAX measures** & calculated columns (`Order Day`, `Month_Name`), interactive slicers (`pizza_category`, `order_date`), and multi-page navigation.
- **SQL:** Aggregate queries, `DISTINCT` order counts, percentage-of-total subqueries, date-part extractions (`DATENAME`), and `TOP 5` ranking queries used to cross-verify dashboard figures.

---

## 📁 Repository Files
- `pizza_sales_analysis.pbix` — Interactive 2-page Power BI report.
- `pizza_sales.csv` — Raw transactional dataset (`48,620` rows, `12` columns).
- `PIZZA SALES SQL QUERIES.txt` — SQL validation queries for KPIs, trends, and top/bottom sellers.
