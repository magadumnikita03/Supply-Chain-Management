# Supply-Chain-Management - Tableau

## 📋 Project Overview
The Order & Delivery Performance Dashboard gives a single, interactive view of delivery delays, order cycle time, fulfilment quality, shipping cost and carrier performance. It is built in Tableau with interactive filters and linked charts, and is based on 12,000 order lines from January 2023 to December 2024.



## 🧩 Dashboard Components
<table width="100%"> <tr> <th align="left" width="35%">Component</th> <th align="left" width="65%">Description</th> </tr> <tr><td><b>📊 KPI Cards</b></td><td>Avg Delay Days, Order Cycle Time, Avg Processing Time, Fill Rate %, Perfect Order %, Shipping Cost %</td></tr> <tr><td><b>📅 Status by Month</b></td><td>Monthly split of On-Time, Slightly Delayed and Delayed orders for 2023 and 2024</td></tr> <tr><td><b>📉 Delay Days Distribution</b></td><td>Number of orders in each delay bucket, from on-time to 21+ days late</td></tr> <tr><td><b>🚛 On-Time Delivery % by Carrier</b></td><td>Compares carriers by average delay days</td></tr> <tr><td><b>📋 Ship Mode Table</b></td><td>Orders, revenue, average transit time, on-time % and cost per order for each ship mode</td></tr> <tr><td><b>⏱️ Average Transit Time by Ship Mode</b></td><td>Average days in transit for Same-day, Air, Road, Rail and Sea</td></tr> <tr><td><b>⚠️ Delayed Orders by Carrier</b></td><td>Number of late orders handled by each carrier</td></tr> <tr><td><b>🎛️ Filters</b></td><td>Supplier Tier, Delay Bucket, Customer Region, Ship Mode, Order Date, Delivery Status</td></tr> </table>


## 📊 KPI Cards

| ⏳ Avg Delay Days | 🔁 Order Cycle Time | ⚙️ Avg Processing Time | 📦 Fill Rate | 🎯 Perfect Order | 💵 Shipping Cost |
| --- | --- | --- | --- | --- | --- |
| **4.29** | **11.4 days** | **4.9 days** | **96.9%** | **55.9%** | **0.84%** |
| Average delay for late orders, in days | Processing time plus transit time | Average days from order to shipment | Share of ordered units that were shipped | Share of orders on time and fully filled | Shipping cost as a share of revenue |
| Late orders arrive about four days after the promised date | About 4.9 days processing and 6.5 days transit | A large part of the total cycle time | Stock availability is not the main problem | A stricter measure of service quality | Shipping is a small part of revenue |


## 📈 Charts

1. **Status by Month (100% Stacked Column):** shows the share of On-Time, Slightly Delayed and Delayed orders in every month of 2023 and 2024. The mix stays steady, so delivery performance did not improve over time.
2. **Delay Days Distribution (Line):** counts orders by delay bucket. 7,924 orders arrive on time, and the counts fall steadily as delays get longer, with only 24 orders delayed by 21 days or more.
3. **On-Time Delivery % by Carrier (Bar):** compares carriers by average delay days on late orders, so the slowest carriers stand out. Sea carriers such as Maersk and MSC have the longest average delays.
4. **Ship Mode Table:** one table with orders, revenue, average transit time, on-time % and cost per order for Air, Rail, Road, Same-day and Sea.
5. **Average Transit Time by Ship Mode (Dot Plot):** shows how long each ship mode takes, from 1.0 day for Same-day to 24.5 days for Sea.
6. **Delayed Orders by Carrier (Bar):** ranks carriers by number of late orders. DHL (482), FedEx (465) and Local Courier (450) lead the list.


## 🚢 Ship Mode Summary

| Ship Mode | Orders | Revenue | Avg Transit (Days) | On-Time % | Cost per Order |
| --- | --- | --- | --- | --- | --- |
| **Air** | 3,604 | $61.7M | 2.5 | 61.5% | $206.1 |
| **Rail** | 1,965 | $31.1M | 9.4 | 57.4% | $69.1 |
| **Road** | 4,643 | $74.2M | 6.5 | 81.8% | $87.6 |
| **Same-day** | 1,000 | $14.1M | 1.0 | 12.5% | $298.1 |
| **Sea** | 788 | $12.9M | 24.5 | 83.2% | $49.9 |


## 🎛️ Interactive Filters

| Filter | Use |
| --- | --- |
| **Supplier Tier** | Compare Tier A, B and C suppliers |
| **Delay Bucket** | Focus on a range of delay lengths |
| **Customer Region** | Analyze delivery performance by customer region |
| **Ship Mode** | Compare Air, Road, Rail, Sea and Same-day |
| **Order Date** | Slide to a period between 1 Jan 2023 and 30 Dec 2024 |
| **Delivery Status** | Show On-Time, Slightly Delayed or Delayed orders |

Selecting a filter updates the connected KPIs and charts at once.


## 📐 KPI Definitions

| KPI | Definition |
| --- | --- |
| **Avg Delay Days** | Average of `Delay_Days` for late orders, where Delay Days = max(0, Actual Delivery - Promised Delivery) |
| **Order Cycle Time** | Average Processing Days + average Transit Days |
| **Avg Processing Time** | Average of Ship Date - Order Date |
| **Fill Rate %** | Shipped Quantity / Order Quantity |
| **Perfect Order %** | Orders delivered On-Time with a Fill Rate of 100%, divided by total orders |
| **Shipping Cost %** | Total Shipping Cost / Total Revenue |
| **On-Time %** | Orders with Delivery Status On-Time, divided by total orders |


## 🎯 Purpose

The dashboard helps managers answer three questions:

- **How are we performing?** Cycle time, fill rate and perfect order %.
- **Where are we falling short?** Late deliveries, at 34% of orders (4,076 of 12,000).
- **Where should we act?** The filters and carrier charts show which ship modes, carriers, regions and supplier tiers drive the delays.


## 🔍 Key Insights

- Only **55.9%** of orders are perfect (on time and fully filled), while fill rate is strong at **96.9%**. So the gap is about delivery timing, not stock availability.
- About **34%** of orders (4,076 of 12,000) arrive late, but most are short delays. Only **24** orders were more than 21 days late.
- When an order is late, it arrives about **4.3 days** after the promised date.
- **Same-day shipping is the weakest mode:** only **12.5%** of orders arrive on time, and it is also the most expensive at **$298.1** per order.
- **Sea (83.2%) and Road (81.8%)** are the most reliable modes. Sea is also the cheapest at **$49.9** per order, though it takes **24.5 days** in transit.
- **Road** generates the most revenue (**$74.2M**) and the most orders (**4,643**), followed by Air (**$61.7M**).
- **DHL, FedEx and Local Courier** handle the most late orders, while Local Courier and Dunzo Express (both same-day carriers) have the worst on-time rates.
- Shipping cost is only **0.84%** of revenue, so spending a little more on reliable carriers would have a small effect on margin.
- Average processing time is **4.9 days** of the **11.4-day** cycle, which makes faster order processing a clear way to shorten delivery.


## ✅ Recommendations

1. Review same-day carriers, or set realistic delivery promises for same-day orders.
2. Shift volume from Air and Rail to Road and Sea where speed allows, since they deliver more reliably.
3. Work with DHL, FedEx and Local Courier to reduce late deliveries.
4. Reduce order processing time to shorten the overall cycle.


## 🛠️ Tools Used

**Tableau:** dashboard design, calculated fields, filters, charts and tables
