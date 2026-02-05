# 📊 xyz.com B2B Sales & Customer Performance Analysis (H1 2004)

![SQL](https://img.shields.io/badge/Language-MySQL-orange)
![Status](https://img.shields.io/badge/Status-Completed-green)
![Domain](https://img.shields.io/badge/Domain-B2B_Commerce-blue)

---

## 📌 Project Overview
**xyz.com** is a B2B startup that provides indirect goods to business clients.  
Ahead of its **Quarterly Townhall Review**, the company requires a clear and structured evaluation of its performance during the **first half of 2004**.

This project transforms **raw transactional data** into actionable insights by analyzing:
- Revenue trends across quarters
- Customer acquisition and conversion effectiveness
- Product demand and customer retention patterns

The goal is to support **strategic decision-making** using data-driven evidence rather than intuition.

---

## 🎯 Business Objectives
📈 **Sales Growth Evaluation**  
Measure revenue and transaction volume changes between Q1 and Q2 2004.

👥 **Customer Acquisition & Conversion**  
Analyze how effectively new business clients convert into active buyers.

📦 **Product Demand Assessment**  
Identify high-performing and underperforming product categories.

🔁 **Customer Retention Tracking**  
Evaluate repeat purchase behavior across consecutive quarters.

---

## 🗂️ Dataset Overview

### 📦 Orders Data (Q1 & Q2)
**Tables**: `orders_1`, `orders_2`

| Column | Description |
|------|------------|
| orderNumber | Unique transaction identifier |
| orderDate | Order placement date (Jan–Jun 2004) |
| status | Order status (e.g., Shipped, Resolved) |
| customerID | Linked customer identifier |
| productCode | Product identifier |
| quantityOrdered | Units purchased |
| priceEach | Unit price |

### 👥 Customer Data
**Table**: `customer`

| Column | Description |
|------|------------|
| customerID | Unique business identifier |
| customerName | Company name |
| city / country | Business location |
| createDate | Registration date |

---

## 🛠️ Tools & Techniques
- **Language**: MySQL  
- **Techniques**:
  - Multi-table UNION
  - Subqueries
  - Date & Quarter Extraction
  - Aggregation & Filtering
  - Retention Cohort Analysis

---

## 🔍 Analysis & Key Insights

## 📊 1. Sales Growth & Performance Analysis

### 🅐 Total Sales & Revenue (Q1 vs Q2 2004)

#### 🧩 SQL Query
```sql
SELECT 
  SUM(quantityOrdered) AS total_units,
  SUM(quantityOrdered * priceEach) AS revenue
FROM orders_1
WHERE status = 'Shipped';

SELECT 
  SUM(quantityOrdered) AS total_units,
  SUM(quantityOrdered * priceEach) AS revenue
FROM orders_2
WHERE status = 'Shipped';
```
### 📈 Output

![Sub-Category Output](./assets/output_previews/1AP2.jpeg)

*The table compares total units sold and total revenue generated in Q1 2004 (top) Q2 2004 (bottom) **

💡 Key Business Insights

📉 Revenue Decline
Revenue decreased by ~24%, from 799.5M in Q1 to 607.5M in Q2.

📦 Sales Volume Contraction
Units sold dropped from 8,694 → 6,717, indicating reduced B2B purchasing activity.

✅ Clean Revenue Signal
Filtering by Shipped ensures only completed, realized transactions are analyzed.

### 🅑 Overall Sales Performance Comparison

This step consolidates Q1 and Q2 data to provide a direct quarterly comparison.

### 🧩 SQL Query
```sql
SELECT
  quarter,
  SUM(quantity) AS total_units,
  SUM(quantity * priceEach) AS revenue
FROM (
  SELECT quantityOrdered AS quantity, priceEach, 'Q1' AS quarter
  FROM orders_1
  WHERE status = 'Shipped'
  UNION
  SELECT quantityOrdered AS quantity, priceEach, 'Q2' AS quarter
  FROM orders_2
  WHERE status = 'Shipped'
) t
GROUP BY quarter;
```
### 📈 Output

![Sub-Category Output](./assets/output_previews/1BP2.jpeg)

*The unified table shows total units sold and revenue per quarter for H1 2004*

💡 Key Business Insights

🏆 Q1 Revenue Dominance
Q1 contributed 56.8% of total H1 revenue.

📊 Pricing Stability
Revenue decline is primarily driven by fewer transactions, not price drops.

⚠️ Early Warning Signal
The Q2 decline signals weakening demand or sales pipeline issues.

---

## 👥 2. B2B Customer Analytics & Acquisition

### 🅐 Customer Acquisition Growth Tracking

This analysis evaluates new customer registrations per quarter.

### 🧩 SQL Query
```sql
  SELECT
  quarter,
  COUNT(DISTINCT customerID) AS total_customers
FROM (
  SELECT customerID, QUARTER(createDate) AS quarter
  FROM customer
  WHERE createDate BETWEEN '2004-01-01' AND '2004-06-30'
) t
GROUP BY quarter;
```

### 📈 Output

![Sub-Category Output](./assets/output_previews/2AP2.jpeg)

*The table shows the number of newly registered customers in Q1 and Q2 2004.*

💡 Key Business Insights

📉 Acquisition Slowdown
New registrations fell from 43 → 35 customers (−18.6%).

🧊 Momentum Loss
Early growth in Q1 was not sustained into Q2.

📢 Strategic Implication
Marketing reach or onboarding appeal may need improvement.

### 🅑 Customer Transaction Conversion Tracking

This step identifies how many registered customers actually made purchases.

### 🧩 SQL Query
```sql
SELECT
  quarter,
  COUNT(customerID) AS active_customers
FROM (
  SELECT customerID, QUARTER(createDate) AS quarter
  FROM customer
  WHERE createDate BETWEEN '2004-01-01' AND '2004-06-30'
    AND customerID IN (
      SELECT DISTINCT customerID FROM orders_1
      UNION
      SELECT DISTINCT customerID FROM orders_2
    )
) t
GROUP BY quarter;
```
### 📈 Output

![Sub-Category Output](./assets/output_previews/2BP2.jpeg)

*The table displays the number of registered customers who completed at least one transaction.*

💡 Key Business Insights

🎯 Moderate Conversion Rate
58.1% (Q1) and 54.3% (Q2) of registered customers became buyers.

🚪 High Dormancy Risk
Nearly 45% of new customers never transacted.

🔧 Operational Opportunity
Early engagement or welcome incentives could boost activation.


### 🅒 Top Product Categories Analysis (Q2 2004)

This analysis identifies high-demand product categories based on order frequency and volume.

### 🧩 SQL Query
```sql
SELECT *
FROM (
  SELECT
    LEFT(productCode, 3) AS categoryID,
    COUNT(DISTINCT orderNumber) AS total_order,
    SUM(quantityOrdered) AS total_units
  FROM orders_2
  WHERE status = 'Shipped'
  GROUP BY LEFT(productCode, 3)
) t
ORDER BY total_order DESC;
```

### 📈 Output

![Sub-Category Output](./assets/output_previews/2CP2.jpeg)

*The table ranks product categories by number of orders and units sold.*

💡 Key Business Insights

🏆 Category Leaders
S18 and S24 contribute nearly 50% of total Q2 orders.

🚀 High Inventory Velocity
S18 shows both high order frequency and volume.

🧪 Niche Segments
Low-activity categories (e.g., S72) may require targeted sales efforts.

### 🅓 Customer Retention Tracking (Q1 → Q2)

This analysis measures how many Q1 customers returned and purchased again in Q2.

### 🧩 SQL Query
```sql
-- Total unique customers in Q1
SELECT COUNT(DISTINCT customerID) FROM orders_1;

-- Retained customers in Q2
SELECT
  (COUNT(DISTINCT customerID) * 100 / 25) AS retention_rate
FROM orders_1
WHERE customerID IN (
  SELECT DISTINCT customerID FROM orders_2
);
```
### 📈 Output

![Sub-Category Output](./assets/output_previews/2DP2.jpeg)

*The output shows the percentage of Q1 customers who placed repeat orders in Q2.*

💡 Key Business Insights

🔁 Early Retention Signal
24% of Q1 customers returned in the following quarter.

🧠 Product-Market Fit Indicator
Repeat purchases suggest recurring B2B demand.

💰 Cost-Efficient Growth Lever
Improving retention is more efficient than acquiring new customers.
