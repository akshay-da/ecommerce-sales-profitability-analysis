# E-Commerce Sales & Profitability Analysis

End-to-end Data Analytics project built during my Data Analyst Internship at **Primeor Solutions** (November 2026) using **Excel (WPS Spreadsheets)**, **MySQL Workbench**, and **Power BI Desktop**.

## Project Overview
This project analyzes **51,325 raw global e-commerce records** (2011–2014) to clean data quality issues, uncover profitability drivers, and identify where heavy discounting and specific products are causing losses.

## Tools Used
- **Spreadsheets (Excel / WPS):** Data cleaning, KPI calculations, Pivot Tables, and charts
- **MySQL Workbench:** Database creation, `LOAD DATA INFILE` import, and 10 business SQL queries
- **Power BI Desktop:** Power Query cleanup, DAX calculations, and a 3-page interactive dashboard

## What I Did
1. **Data Cleaning:** Removed 54 exact duplicate rows (leaving 51,271 clean rows), filled 79 missing customer names with `"Unknown"` and 14 blank profit cells with `0`, standardized `order_date` and `ship_date` to `YYYY-MM-DD`, verified numeric sales values, and trimmed extra spaces from `product_name`.
2. **SQL Analysis (`SQL_Queries.sql`):** Wrote 10 queries covering top profitable products, top customers, region and market revenue, category profit and discounts, negative-profit orders, monthly trends, sub-categories, and ship mode usage.
3. **Power BI Dashboard (`Primeor_Ecommerce_Dashboard.pbix`):** Built 3 interactive pages (`Executive Overview`, `Sales Analysis`, and `Product & Customer Insights`) with KPI cards, slicers, Top N filters, and a DAX `Profit Margin %` measure.

## Key Findings
- **Overall Performance:** $12.64M in total sales and $1.47M in profit (**11.61% profit margin**) across **25,029 unique orders**, with sales nearly doubling from $2.26M (2011) to $4.29M (2014).
- **Discount Impact:** 12,538 line items lost money (-$920K total loss). Orders with 0% discount earned +$1.77M, while orders discounted above 20% lost **-$814,619**.
- **Category & Sub-Category:** Technology led with a **13.98% margin** ($663K profit), while Furniture trailed at **6.97%** ($286K profit) due to the highest average discount (16.80%). **Tables** was the only money-losing sub-category (-$64,113 profit on a 29.11% average discount).
- **Markets, Segments & Shipping:** APAC ($3.58M) and EU ($2.94M) drove over half of global sales, Consumer buyers made up 51.5% of sales, peak sales occurred in November–December, and Standard Class handled 60% of shipments.

## Business Suggestions
- Cap routine discounts at 15%–20% and require approval for higher discounts on Furniture and Tables.
- Review pricing and shipping costs for Tables and top loss-making products such as the Cubify CubeX 3D Printer Double Head Print (-$8,880).
- Plan Q4 inventory around high-margin winners (Copiers, Phones, Bookcases) in APAC, EU, and Central ahead of the November–December surge.
- Use targeted bundles during January–February to smooth out the post-holiday dip and negotiate bulk carrier rates for Standard Class.

## Dashboard Previews
<img width="903" height="504" alt="page1_overview" src="https://github.com/user-attachments/assets/39107115-a351-4727-b785-bfbca54020ad" />
<img width="902" height="507" alt="page2_sales" src="https://github.com/user-attachments/assets/1022cba5-55fe-4993-9f4b-e537ab6d0231" />
<img width="900" height="497" alt="page3_insights" src="https://github.com/user-attachments/assets/183c3e58-27b6-4142-b80d-f9b2e5f92e34" />




## Files in This Repository
- `SQL_Queries.sql` — 10 MySQL business analysis queries
- `Excel_Analysis.xlsx` — KPI summary, Pivot Tables, and 4 charts
- `Primeor_Ecommerce_Dashboard.pbix` — 3-page interactive Power BI dashboard
- `Final_Business_Insights_Report.pdf` — Summary report with findings and recommendations
