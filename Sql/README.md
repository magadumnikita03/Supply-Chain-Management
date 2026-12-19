# 🗄️ Supply-Chain-Management - SQL


## 📋 Project Overview

This project uses **MySQL** to analyse supply chain performance across **12,000 orders from January 2023 to December 2024**. A set of 16 queries answers questions about sales and profit, delivery performance, supplier quality, fill rate and inventory, using a star-schema database with six tables.

The analysis moves from simple aggregations to joins, common table expressions (CTEs) and window functions, so it works both as a business analysis and as a showcase of practical SQL skills.



## 🗂️ Database Schema

**Database name:** `supply_chain`

| Table | Type | Rows | Description |
| --- | --- | --- | --- |
| `Fact_Orders` | Fact | 12,000 | One row per order line, with dates, quantities, revenue, COGS, shipping cost, delay days and delivery status |
| `Fact_Inventory` | Fact | 6,228 | Month-end stock snapshot per product and warehouse (2024) |
| `Dim_Product` | Dimension | 92 | Product name, category, sub-category, unit cost and price |
| `Dim_Supplier` | Dimension | 32 | Supplier name, country, tier (A, B, C) and reliability score |
| `Dim_Customer` | Dimension | 1,500 | Customer region, country, city and segment |
| `Dim_Warehouse` | Dimension | 20 | Warehouse city, country, region and capacity |



## 📚 Query Catalogue

All 16 queries are in `supply_chain_analysis.sql`.

### 💰 Sales and Profit

| # | Query | Business Question | Key SQL |
| --- | --- | --- | --- |
| Q1 | Total revenue, cost, profit and margin | How profitable is the business overall? | `SUM`, `ROUND` |
| Q2 | Revenue and margin by category | Which categories earn the most and at what margin? | `JOIN`, `GROUP BY` |
| Q3 | Top 10 products by revenue | Which products matter most? | `JOIN`, `ORDER BY`, `LIMIT` |
| Q4 | Revenue by customer region | Where do sales come from? | `JOIN`, `GROUP BY` |
| Q5 | Top 5 customers by revenue | Who are the biggest customers? | `JOIN`, `LIMIT` |
| Q6 | Monthly revenue trend with growth % | How does revenue move month to month? | `CTE`, `LAG()` window function |


### 🚚 Delivery Performance

| # | Query | Business Question | Key SQL |
| --- | --- | --- | --- |
| Q7 | Overall on-time delivery % | What share of orders arrives on time? | `CASE WHEN`, `SUM` |
| Q8 | Delay and on-time % by ship mode | Which ship modes are least reliable? | `GROUP BY`, `AVG`, `CASE WHEN` |
| Q9 | Carrier performance | Which carriers deliver best, and at what cost? | `GROUP BY`, `AVG`, `CASE WHEN` |
| Q10 | Warehouses with the most delayed orders | Where do delays happen? | `JOIN`, `CASE WHEN` |


### 🏭 Supplier Performance

| # | Query | Business Question | Key SQL |
| --- | --- | --- | --- |
| Q11 | Supplier scorecard | Which suppliers have the worst on-time %? | `JOIN`, `CASE WHEN`, multi-column `GROUP BY` |
| Q12 | Supplier tier effect on delivery | Does tier A, B or C change delivery results? | `JOIN`, `GROUP BY` |
| Q13 | Rank suppliers inside each country | Who is the most reliable supplier in each country? | `RANK() OVER (PARTITION BY ...)` |


### 📦 Fill Rate and Inventory

| # | Query | Business Question | Key SQL |
| --- | --- | --- | --- |
| Q14 | Fill rate % by category | How much of each order is shipped? | `JOIN`, `SUM` ratio |
| Q15 | Warehouse stock and days of supply | Which warehouses hold too much stock? | `JOIN`, `AVG`, `ORDER BY` |
| Q16 | Top 3 products by revenue in each category | What are the best sellers within each category? | Subquery, `ROW_NUMBER() OVER (PARTITION BY ...)` |



## 🧠 SQL Concepts Used

| Concept | Where It Is Used |
| --- | --- |
| **Aggregate functions** (`SUM`, `AVG`, `COUNT`) | Q1 to Q16 |
| **Joins** (`JOIN` across fact and dimension tables) | Q2 to Q5, Q10 to Q12, Q14 to Q16 |
| **Conditional aggregation** (`CASE WHEN`) | Q7 to Q11 |
| **CTE** (`WITH`) | Q6 |
| **Window functions** (`LAG`, `RANK`, `ROW_NUMBER`) | Q6, Q13, Q16 |
| **Subqueries** | Q16 |
| **Date functions** (`DATE_FORMAT`) | Q6 |
| **Sorting and limiting** (`ORDER BY`, `LIMIT`) | Q2 to Q5, Q16 |



## 📊 Sample Results
<table width="100%"> <tr> <th align="left" width="50%">💰 Q1 - Revenue, Cost and Profit</th> <th align="left" width="50%">🗂️ Q2 - Revenue and Margin by Category</th> </tr> <tr> <td valign="top">• Revenue: <b>$193.99M</b><br>• COGS: <b>$123.83M</b><br>• Gross profit: <b>$70.16M</b><br>• Margin: <b>36.2%</b></td> <td valign="top">• Electronics leads with <b>$152.7M</b> (78.7%)<br>• Highest margin: Healthcare <b>39.2%</b><br>• Lowest margin: Food &amp; Beverage <b>35.1%</b></td> </tr> <tr> <th align="left" width="50%">🏆 Q3 - Top 10 Products</th> <th align="left" width="50%">🌍 Q4 - Revenue by Region</th> </tr> <tr> <td valign="top">• #1 Gaming Laptop Deluxe: <b>$40.3M</b><br>• #2 Business Laptop Basic: <b>$32.5M</b><br>• 8 of the top 10 are Electronics</td> <td valign="top">• Asia: <b>$76.3M</b> (about 39%)<br>• Europe: <b>$42.3M</b><br>• North America: <b>$41.2M</b></td> </tr> <tr> <th align="left" width="50%">👤 Q5 - Top 5 Customers</th> <th align="left" width="50%">📅 Q6 - Monthly Revenue Trend</th> </tr> <tr> <td valign="top">• #1 CUST00576 (Mexico): <b>$3.52M</b><br>• All five are <b>Wholesale</b> customers<br>• Two are from Argentina</td> <td valign="top">• Peak: May 2024 at <b>$10.9M</b><br>• Low: Sep 2023 at <b>$4.5M</b><br>• Growth swings from <b>-55.1%</b> to <b>+129.6%</b></td> </tr> <tr> <th align="left" width="50%">✅ Q7 - On-Time Delivery %</th> <th align="left" width="50%">🚚 Q8 - Ship Mode Performance</th> </tr> <tr> <td valign="top">• On-time delivery: <b>66.0%</b><br>• About <b>34%</b> of orders arrive late</td> <td valign="top">• Same-day: <b>12.5%</b> on time (3.92 days late)<br>• Sea: <b>83.2%</b> on time<br>• Road: <b>81.8%</b> on time</td> </tr> <tr> <th align="left" width="50%">🚛 Q9 - Carrier Performance</th> <th align="left" width="50%">🏭 Q10 - Warehouse Delays</th> </tr> <tr> <td valign="top">• Worst: Local Courier <b>9.8%</b> on time at $299.97 per order<br>• Best: MSC <b>85.3%</b> on time at $49.68 per order<br>• Same-day carriers are the least reliable and the most expensive</td> <td valign="top">• Highest: São Paulo <b>18.4%</b> delayed<br>• Then Shanghai <b>17.6%</b> and Los Angeles <b>16.9%</b><br>• Lowest: Rotterdam <b>13.2%</b></td> </tr> <tr> <th align="left" width="50%">📋 Q11 - Supplier Scorecard</th> <th align="left" width="50%">🥇 Q12 - Supplier Tier Effect</th> </tr> <tr> <td valign="top">• Worst: Titan Corp <b>53.7%</b> on time (Tier A)<br>• Then Sigma Industries <b>56.9%</b> (Tier C)<br>• Best: Kinetic Partners <b>76.5%</b></td> <td valign="top">• Tier A: <b>70.0%</b> on time (1.12 days delay)<br>• Tier B: <b>65.6%</b> on time<br>• Tier C: <b>59.6%</b> on time (2.03 days delay)</td> </tr> <tr> <th align="left" width="50%">🔢 Q13 - Supplier Rank by Country</th> <th align="left" width="50%">📦 Q14 - Fill Rate by Category</th> </tr> <tr> <td valign="top">• Most reliable supplier ranked in all 7 countries<br>• Germany: Horizon Group <b>97.8</b><br>• India: Summit Partners <b>97.2</b></td> <td valign="top">• Range: <b>96.3% to 97.3%</b><br>• Highest: Home &amp; Kitchen <b>97.3%</b><br>• Lowest: Healthcare <b>96.3%</b></td> </tr> <tr> <th align="left" width="50%">🏬 Q15 - Warehouse Days of Supply</th> <th align="left" width="50%">⭐ Q16 - Top 3 Products per Category</th> </tr> <tr> <td valign="top">• Highest: Toronto <b>349.5 days</b><br>• Lowest: Dubai <b>256.9 days</b><br>• Every warehouse is above 250 days, which points to overstock</td> <td valign="top">• Electronics: <b>Gaming Laptop Deluxe</b><br>• Home &amp; Kitchen: <b>Office Chair Lite</b><br>• Apparel: <b>Running Shoes Pro</b></td> </tr> </table>
📋 Detailed Results
Click to see the full result tables for all 16 queries



#	Query	Key result
Q1	Revenue, cost, profit, margin	$193.99M revenue, $70.16M gross profit, 36.2% margin
Q2	Category revenue and margin	Electronics $152.7M (about 79%), margins between 35.1% and 39.2%
Q3	Top 10 products	Gaming Laptop Deluxe leads with $40.3M. Eight of the top 10 are Electronics
Q4	Revenue by region	Asia $76.3M, then Europe $42.3M and North America $41.2M
Q5	Top 5 customers	All Wholesale, led by CUST00576 (Mexico) with $3.52M
Q6	Monthly trend and growth	Peak May 2024 ($10.9M), low Sep 2023 ($4.5M), swings from -55.1% to +129.6%
Q7	On-time delivery %	66.0%
Q8	Ship mode delays	Same-day 12.5% on time, Sea 83.2% and Road 81.8% best
Q9	Carrier performance	Local Courier 9.8% and Dunzo Express 15.2% worst. MSC 85.3% best
Q10	Warehouse delays	São Paulo 18.4% worst, Rotterdam 13.2% best
Q11	Supplier scorecard	Titan Corp worst at 53.7% on time, Kinetic Partners best at 76.5%
Q12	Supplier tier effect	Tier A 70.0%, Tier B 65.6%, Tier C 59.6% on time
Q13	Rank within country	Top suppliers: Horizon Group (Germany, 97.8) and Summit Partners (India, 97.2)
Q14	Fill rate by category	96.3% to 97.3% in every category
Q15	Days of supply	257 days (Dubai) to 350 days (Toronto), so overstock everywhere
Q16	Top 3 per category	Electronics: Gaming Laptop Deluxe, Business Laptop Basic, Gaming Laptop Max


## 🔍 Key Insights

- The business earns **$193.99M** in revenue and **$70.16M** in gross profit, a margin of **36.2%**. Margins are steady across categories, from 35.1% to 39.2%.
- **Electronics** drives **78.7%** of revenue. The top two products, Gaming Laptop Deluxe ($40.3M) and Business Laptop Basic ($32.5M), alone make up about **37.5%** of total revenue.
- **Asia** is the largest customer region at **$76.3M**, about 39% of revenue, well ahead of Europe ($42.3M) and North America ($41.2M).
- The five biggest customers are all **Wholesale** accounts, led by a Mexican customer with $3.52M in revenue.
- **Monthly revenue is volatile.** It ranges from $4.5M (September 2023) to $10.9M (May 2024), with month-on-month swings from -55.1% to +129.6%.
- Only **66.0%** of orders arrive on time.
- **Same-day shipping is the least reliable mode:** only 12.5% of orders arrive on time, with an average delay of 3.92 days. **Sea (83.2%) and Road (81.8%)** are the most reliable.
- **Local Courier (9.8%) and Dunzo Express (15.2%)** have the worst on-time rates and also the highest shipping cost, close to **$300 per order**. The best carriers are MSC (85.3%) and Maersk (84.9%).
- **São Paulo** has the highest share of delayed orders (**18.4%**), followed by Shanghai (17.6%) and Los Angeles (16.9%). Rotterdam is lowest at 13.2%.
- **Supplier tier affects delivery:** Tier A suppliers deliver 70.0% on time, against 59.6% for Tier C, whose average delay is nearly twice as long (2.03 vs 1.12 days).
- A high reliability score does not always mean good delivery. **Titan Corp** is a Tier A supplier with a score of 96.0, yet it has the lowest on-time rate (53.7%), although on only 54 orders.
- **Fill rate** is strong in every category, between **96.3% and 97.3%**.
- **Inventory looks high.** Average days of supply ranges from about **257 days (Dubai) to 350 days (Toronto)**, which points to overstock across all warehouses.


## ✅ Recommendations

1. Replace or review the same-day carriers, since they are both the most expensive and the least reliable.
2. Move volume to Tier A suppliers, and set improvement plans for Tier C suppliers and the lowest-ranked suppliers in Q11.
3. Investigate the high delay rates at São Paulo, Shanghai and Los Angeles warehouses.
4. Reduce stock levels where days of supply is highest, to free up cash.
5. Reduce dependence on a few laptop products and on Electronics by growing other categories.


## 🚀 How to Run

**Requirements:** MySQL 8.0 or later (window functions need version 8.0+) and MySQL Workbench.

1. Open **MySQL Workbench** and connect to your local server.
2. Create the database:
   ```sql
   CREATE DATABASE supply_chain;
   USE supply_chain;
   ```
3. Load the six data tables: in the left panel, right-click the `supply_chain` database, choose **Table Data Import Wizard**, and import each CSV file from the `data` folder. Keep the table names exactly as `Fact_Orders`, `Fact_Inventory`, `Dim_Product`, `Dim_Supplier`, `Dim_Customer` and `Dim_Warehouse`.
4. Open `supply_chain_analysis.sql` with **File > Open SQL Script**.
5. Run one query at a time: select it and click the **lightning bolt** icon (or press **Ctrl + Enter**).

**Tip:** Check that date columns were imported as dates, not text, before running Q6.


## 📁 Repository Structure

```
.
├── supply_chain_analysis.sql      # All 16 analysis queries
├── data/                          # CSV files for the six tables
│   ├── Fact_Orders.csv
│   ├── Fact_Inventory.csv
│   ├── Dim_Product.csv
│   ├── Dim_Supplier.csv
│   ├── Dim_Customer.csv
│   └── Dim_Warehouse.csv
└── README.md                      # Project documentation
```


## 🛠️ Tools Used

- **MySQL 8.0:** database and query engine
- **MySQL Workbench:** writing and running queries, importing data
- **SQL:** joins, CTEs, window functions, conditional aggregation and subqueries
