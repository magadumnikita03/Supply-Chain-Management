# Supply-Chain-Management - Power BI

## 📋 Project Overview
The Supply Chain Delivery Performance Dashboard gives a single, interactive view of on-time delivery, delays, lead time, supplier reliability and perfect-order performance. It is built in Power BI with a star-schema data model, DAX measures and slicers, and is based on 12,000 order lines from January 2023 to December 2024, covering 32 suppliers across 7 countries and 92 products in 5 categories.



## 🧩 Dashboard Components
<table width="100%"> <tr> <th align="left" width="35%">Component</th> <th align="left" width="65%">Description</th> </tr> <tr><td><b>📊 KPI Cards</b></td><td>Total Orders, On-Time %, Delayed Orders %, Avg Lead Time (Days), Avg Reliability Score, Perfect Order %</td></tr> <tr><td><b>🍩 Orders by Category</b></td><td>Share of order volume across the five product categories</td></tr> <tr><td><b>🚚 Delivery Status by Supplier Tier</b></td><td>On-Time, Slightly Delayed and Delayed orders split by supplier tier A, B and C</td></tr> <tr><td><b>🗺️ Delayed Orders % by Supplier Country</b></td><td>Map showing which supplier countries have the highest share of delayed orders</td></tr> <tr><td><b>📶 Avg Delay Days by Supplier</b></td><td>Ranks suppliers by average delay in days</td></tr> <tr><td><b>📈 Avg Delay Days by Month</b></td><td>Monthly trend of average delay, by year</td></tr> <tr><td><b>🎛️ Slicers</b></td><td>Year, Supplier Tier, Supplier Country, Sub-Category, Ship Mode</td></tr> </table>



## 📊 KPI Cards

| 🧾 Total Orders | ✅ On-Time % | ⚠️ Delayed Orders % | ⏱️ Avg Lead Time | 🏅 Avg Reliability Score | 🎯 Perfect Order % |
| --- | --- | --- | --- | --- | --- |
| **12,000** | **66.0%** | **15.3%** | **11.4 days** | **86.8** | **55.9%** |
| Total order lines across 2023 and 2024 | Share of orders delivered by the promised date | Share of orders with a significant delay | Processing time plus transit time | Average supplier on-time score out of 100 | Share of orders delivered on time and fully filled |
| 5,972 orders in 2023 and 6,028 in 2024 | Only two in three orders arrive on time | Another 18.7% are slightly delayed | About 4.9 days processing and 6.5 days transit | Tier A about 95, Tier B about 85, Tier C about 73 | A stricter measure of service quality |



## 📈 Charts

1. **Orders by Category (Donut):** shows the share of orders by product category. Electronics leads with 28.3%, followed by Apparel (25.6%), Home & Kitchen (23.9%), Food & Beverage (13.4%) and Healthcare (8.9%).
2. **Delivery Status by Supplier Tier (Column):** splits On-Time, Slightly Delayed and Delayed orders for Tier A, B and C suppliers, which shows how supplier quality affects delivery.
3. **Delayed Orders % by Supplier Country (Map):** shows where delayed orders come from, so sourcing countries can be compared at a glance.
4. **Avg Delay Days by Supplier (Bar):** ranks all suppliers by average delay and highlights the best and worst performers.
5. **Avg Delay Days by Month (Line):** tracks the average delay month by month and year by year, which helps spot seasonal patterns.



## 🎛️ Interactive Slicers

| Slicer              | Use                                       |
| ------------------- | ----------------------------------------- |
| **Year**            | Compare 2023 and 2024                     |
| **Supplier Tier**   | Compare Tier A, B and C suppliers         |
| **Supplier Country**| Focus on one sourcing country             |
| **Sub-Category**    | Drill into a product sub-category         |
| **Ship Mode**       | Compare Air, Road, Rail, Sea and Same-day |

Selecting a slicer updates the connected KPIs and charts at once.



## 🗂️ Data Model

The model is a **star schema** with one fact table, two dimension tables and a date table.

| Table | Type | Rows | Key Columns |
| --- | --- | --- | --- |
| **Fact_Orders** | Fact | 12,000 | Order_ID, Product_ID, Supplier_ID, order and delivery dates, Ship_Mode, Carrier, quantities, Delay_Days, Delivery_Status, Fill_Rate_Pct |
| **Dim_Supplier** | Dimension | 32 | Supplier_ID, Supplier_Name, Supplier_Country, Supplier_Tier, Reliability_Score |
| **Dim_Product** | Dimension | 92 | Product_ID, Product_Name, Category, Sub_Category, Unit_Cost, Unit_Price |
| **Date** | Date table | 731 | Date, Year, Month No, Month |

**Relationships** (all many-to-one, single direction)

| From (Many) | To (One) |
| --- | --- |
| Fact_Orders[Supplier_ID] | Dim_Supplier[Supplier_ID] |
| Fact_Orders[Product_ID] | Dim_Product[Product_ID] |
| Fact_Orders[Order_Date] | Date[Date] |



## 🧮 DAX Measures

| Measure | Purpose | DAX |
| --- | --- | --- |
| **Total Orders** | Count of order lines | `COUNTROWS(Fact_Orders)` |
| **On-Time %** | Share of on-time orders | `DIVIDE(CALCULATE(COUNTROWS(Fact_Orders), Fact_Orders[Delivery_Status] = "On-Time"), COUNTROWS(Fact_Orders))` |
| **Delayed Orders %** | Share of delayed orders | `DIVIDE(CALCULATE(COUNTROWS(Fact_Orders), Fact_Orders[Delivery_Status] = "Delayed"), COUNTROWS(Fact_Orders))` |
| **Avg Lead Time (Days)** | Order-to-delivery time | `AVERAGE(Fact_Orders[Processing_Days]) + AVERAGE(Fact_Orders[Transit_Days])` |
| **Avg Reliability Score** | Supplier reliability | `AVERAGE(Dim_Supplier[Reliability_Score])` |
| **Perfect Order %** | On time and fully filled | `DIVIDE(CALCULATE(COUNTROWS(Fact_Orders), Fact_Orders[Delivery_Status] = "On-Time", Fact_Orders[Fill_Rate_Pct] = 100), COUNTROWS(Fact_Orders))` |
| **Avg Delay Days** | Average delay per order | `AVERAGE(Fact_Orders[Delay_Days])` |



## 🎯 Purpose

The dashboard helps managers answer three questions:

- **How are we performing?** On-time %, lead time and perfect order %.
- **Where are we falling short?** Late deliveries, at 34% of orders (15.3% delayed and 18.7% slightly delayed).
- **Where should we act?** The slicers and charts show which suppliers, countries, tiers and ship modes drive the delays.
  


## 🔍 Key Insights

- Only **66%** of orders arrive on time, and the perfect order rate is just **55.9%**. On-time performance was flat between 2023 (66.2%) and 2024 (65.8%).
- **Same-day shipping is the biggest problem:** only **12.5%** of same-day orders arrive on time, **41.6%** are delayed, and the average delay is 3.9 days.
- **Sea (83.2%) and Road (81.8%)** are the most reliable ship modes, while Air (61.5%) and Rail (57.4%) fall well behind.
- **Supplier tier matters:** Tier A suppliers deliver on time **70.0%** of the time, against 65.6% for Tier B and 59.6% for Tier C. Tier C orders are delayed **20.8%** of the time, against 11.8% for Tier A.
- **Bangladesh** has the highest share of delayed orders (**19.0%**), followed by China (16.1%). **India** has the lowest (13.6%).
- Average delay by supplier ranges from about **0.9 days** for the best suppliers to **2.2 days** for the worst, Sigma Industries.
- Average lead time is **11.4 days**, so cutting the 4.9-day processing time would shorten delivery noticeably.
  


## ✅ Recommendations

1. Review same-day carriers and set realistic promise dates for same-day and rail orders.
2. Move volume from Tier C to Tier A suppliers, or put Tier C suppliers on improvement plans.
3. Work with the slowest suppliers and the highest-delay countries to cut delays.
4. Reduce processing time, since it is a large part of total lead time.
   


## 🛠️ Tools Used

- **Power BI Desktop:** report design, custom theme, slicers, KPI cards, map and charts
- **Power Query:** loading and shaping data from Excel
- **DAX:** KPI measures
- **Data Modelling:** star schema with relationships and a date table
