## Supply chain performance ##
CREATE DATABASE supply_chain;
USE supply_chain;
SELECT COUNT(*) FROM Dim_Product;
SELECT COUNT(*) FROM Dim_Supplier;
SELECT COUNT(*) FROM Dim_Customer;  
SELECT COUNT(*) FROM Dim_Warehouse;
SELECT COUNT(*) FROM Fact_Inventory; 
SELECT COUNT(*) FROM Fact_Orders; 

## Date range of the data ##
SELECT COUNT(*) AS total_orders FROM Fact_Orders; 
SELECT * FROM Fact_Orders LIMIT 10;

-- Sales and profit --

##  Q1 Total revenue, cost, profit and margin ##
 SELECT ROUND(SUM(Revenue),0) AS revenue,
       ROUND(SUM(COGS),0) AS cogs,
       ROUND(SUM(Revenue)-SUM(COGS),0) AS gross_profit,
       ROUND(100.0*(SUM(Revenue)-SUM(COGS))/SUM(Revenue),1) AS margin_pct
FROM Fact_Orders;

## Q2 Revenue and margin by product category ##
SELECT p.Category,
       ROUND(SUM(o.Revenue),0) AS revenue,
       ROUND(100.0*(SUM(o.Revenue)-SUM(o.COGS))/SUM(o.Revenue),1) AS margin_pct
FROM Fact_Orders o
JOIN Dim_Product p ON o.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY revenue DESC;

## Q3 Top 10 products by revenue ##
SELECT p.Product_Name, p.Category, ROUND(SUM(o.Revenue),0) AS revenue
FROM Fact_Orders o
JOIN Dim_Product p ON o.Product_ID = p.Product_ID
GROUP BY p.Product_Name, p.Category
ORDER BY revenue DESC
LIMIT 10;

## Q4 Revenue by customer region ##
SELECT c.Customer_Region, ROUND(SUM(o.Revenue),0) AS revenue
FROM Fact_Orders o
JOIN Dim_Customer c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Region
ORDER BY revenue DESC;

## Q5 Top 10 customers by revenue ##
SELECT c.Customer_ID, c.Customer_Country, c.Customer_Segment,
       ROUND(SUM(o.Revenue),0) AS revenue
FROM Fact_Orders o
JOIN Dim_Customer c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Country, c.Customer_Segment
ORDER BY revenue DESC
LIMIT 5;

## Q6 Monthly revenue trend with growth % ##
WITH monthly AS (
  SELECT DATE_FORMAT(Order_Date,'%Y-%m') AS ym, SUM(Revenue) AS rev
  FROM Fact_Orders
  GROUP BY DATE_FORMAT(Order_Date,'%Y-%m')
)
SELECT ym, ROUND(rev,0) AS revenue,
       ROUND(100.0*(rev - LAG(rev) OVER (ORDER BY ym)) / LAG(rev) OVER (ORDER BY ym),1) AS growth_pct
FROM monthly
ORDER BY ym;


-- Delivery performance --

## Q7 Overall on-time delivery % ##
SELECT ROUND(100.0*SUM(CASE WHEN Delivery_Status='On-Time' THEN 1 ELSE 0 END)/COUNT(*),1) AS otd_pct
FROM Fact_Orders;

## Q8 Delay and on-time % by ship mode ##
SELECT Ship_Mode, COUNT(*) AS orders,
       ROUND(AVG(Delay_Days),2) AS avg_delay_days,
       ROUND(100.0*SUM(CASE WHEN Delivery_Status='On-Time' THEN 1 ELSE 0 END)/COUNT(*),1) AS otd_pct
FROM Fact_Orders
GROUP BY Ship_Mode
ORDER BY avg_delay_days DESC;

## Q9 Carrier performance ##
SELECT Carrier, COUNT(*) AS orders,
       ROUND(AVG(Delay_Days),2) AS avg_delay_days,
       ROUND(100.0*SUM(CASE WHEN Delivery_Status='On-Time' THEN 1 ELSE 0 END)/COUNT(*),1) AS otd_pct,
       ROUND(AVG(Shipping_Cost),2) AS avg_shipping_cost
FROM Fact_Orders
GROUP BY Carrier
ORDER BY otd_pct;

## Q10 Warehouses with the most delayed orders ##
SELECT w.Warehouse_City, COUNT(*) AS orders,
       SUM(CASE WHEN o.Delivery_Status='Delayed' THEN 1 ELSE 0 END) AS delayed_orders,
       ROUND(100.0*SUM(CASE WHEN o.Delivery_Status='Delayed' THEN 1 ELSE 0 END)/COUNT(*),1) AS delayed_pct
FROM Fact_Orders o
JOIN Dim_Warehouse w ON o.Warehouse_ID = w.Warehouse_ID
GROUP BY w.Warehouse_City
ORDER BY delayed_pct DESC;


-- Supplier performance --

## Q11 Supplier scorecard (worst on-time % first ##
 SELECT s.Supplier_Name, s.Supplier_Country, s.Supplier_Tier, s.Reliability_Score,
       COUNT(*) AS orders,
       ROUND(100.0*SUM(CASE WHEN o.Delivery_Status='On-Time' THEN 1 ELSE 0 END)/COUNT(*),1) AS otd_pct,
       ROUND(AVG(o.Delay_Days),2) AS avg_delay_days
FROM Fact_Orders o
JOIN Dim_Supplier s ON o.Supplier_ID = s.Supplier_ID
GROUP BY s.Supplier_Name, s.Supplier_Country, s.Supplier_Tier, s.Reliability_Score
ORDER BY otd_pct;

## Q12 Does supplier tier (A / B / C) affect delivery? ##
SELECT s.Supplier_Tier, COUNT(*) AS orders,
       ROUND(100.0*SUM(CASE WHEN o.Delivery_Status='On-Time' THEN 1 ELSE 0 END)/COUNT(*),1) AS otd_pct,
       ROUND(AVG(o.Delay_Days),2) AS avg_delay_days
FROM Fact_Orders o
JOIN Dim_Supplier s ON o.Supplier_ID = s.Supplier_ID
GROUP BY s.Supplier_Tier
ORDER BY s.Supplier_Tier;

## Q13 Rank suppliers inside each country ##
SELECT Supplier_Country, Supplier_Name, Reliability_Score,
       RANK() OVER (PARTITION BY Supplier_Country ORDER BY Reliability_Score DESC) AS rnk
FROM Dim_Supplier;


-- Fill rate and inventory --

## Q14 Fill rate % by category ##
SELECT p.Category,
       ROUND(100.0*SUM(o.Shipped_Quantity)/SUM(o.Order_Quantity),1) AS fill_rate_pct
FROM Fact_Orders o
JOIN Dim_Product p ON o.Product_ID = p.Product_ID
GROUP BY p.Category;

## Q15 Warehouse stock and days of supply (high days = overstock) ##
SELECT w.Warehouse_City,
       ROUND(AVG(i.Stock_On_Hand)) AS avg_stock,
       ROUND(AVG(i.Days_Of_Supply),1) AS avg_days_supply,
       w.Capacity_Units
FROM Fact_Inventory i
JOIN Dim_Warehouse w ON i.Warehouse_ID = w.Warehouse_ID
GROUP BY w.Warehouse_City, w.Capacity_Units
ORDER BY avg_days_supply DESC;

## Q16 Top 3 products by revenue inside each category ##
SELECT * FROM (
  SELECT p.Category, p.Product_Name, ROUND(SUM(o.Revenue),0) AS revenue,
         ROW_NUMBER() OVER (PARTITION BY p.Category ORDER BY SUM(o.Revenue) DESC) AS rn
  FROM Fact_Orders o
  JOIN Dim_Product p ON o.Product_ID = p.Product_ID
  GROUP BY p.Category, p.Product_Name
) t
WHERE rn <= 3;




 
 
