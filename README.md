# Target Brazil E-Commerce Data Analysis (SQL)

SQL-based analysis of Target Brazil's e-commerce data (2016–2018)

## 1. Project Overview

This project involves analyzing Target Brazil's e-commerce dataset using SQL to understand customer behavior, sales performance, payment preferences, freight costs, and delivery efficiency.

The objective was to explore business trends, identify patterns in customer purchasing behavior, evaluate delivery performance, and generate actionable business recommendations using SQL.

## 2. Business Problem

Target Brazil wanted to understand its e-commerce operations and customer behavior between 2016 and 2018.

The analysis focuses on answering key business questions:

- How have order volumes evolved over time?
- Which states contribute the most customers and sales?
- What are the purchasing patterns across different times of the day?
- How do freight costs and delivery times vary across states?
- Which payment methods and installment options do customers prefer?
- How can the business improve its operational efficiency and customer experience?

## 3. Dataset Description

The dataset contains approximately 100,000 e-commerce orders placed between 2016 and 2018.

It consists of eight CSV files:

| Table | Description |
|---|---|
| Customers | Customer location and identification details |
| Orders | Order status and purchase/delivery timestamps |
| Order Items | Product prices, freight values and seller information |
| Payments | Payment types, installments and payment values |
| Order Reviews | Customer review scores and review dates |
| Products | Product categories and physical attributes |
| Sellers | Seller location and identification details |
| Geolocation | Geographical coordinates and location information |

## 4. Tools & Technologies

- MySQL
- MySQL Workbench 8.0
- SQL

## 5. SQL Concepts Used

The project involved several SQL concepts and functions:

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions: COUNT(), SUM(), AVG(), MIN(), MAX()
- DISTINCT
- CASE statements
- INNER JOIN and multiple table joins
- Subqueries
- UNION ALL
- LIMIT
- Date and time functions: YEAR(), MONTH(), HOUR(), DATEDIFF()
- ROUND()

## 6. Key Analysis & Findings

### A. Customer and Order Analysis

- São Paulo (SP) has the highest customer concentration, with 41,746 customers, representing 41.98% of the customer base.
- Rio de Janeiro (RJ) and Minas Gerais (MG) follow with 12,852 and 11,635 customers, respectively.
- The top three states account for approximately 66.60% of all customers.
- Order activity increased significantly from 45,101 orders in 2017 to 54,011 orders in 2018.

### B. Purchasing Patterns

- August recorded the highest monthly order volume, with 10,843 orders.
- May and July also recorded high order volumes.
- Afternoon was the most popular ordering period, accounting for 38,135 orders.
- Dawn recorded the lowest activity, with 5,242 orders.

### C. Sales and Economic Analysis

The total payment value for orders placed between January and August increased significantly:

| Period | Total Payment Value |
|---|---:|
| January–August 2017 | 3,669,022.12 |
| January–August 2018 | 8,694,733.84 |

This represents an increase of approximately **136.98%**.

São Paulo recorded the highest total order-item price at 5,202,955.05.

### D. Freight Analysis

- São Paulo recorded the highest total freight value at 718,723.07.
- Roraima (RR) had the highest average freight value at 42.98.
- São Paulo (SP) had the lowest average freight value at 15.15.

This highlights significant differences in shipping costs across Brazilian states.

### E. Delivery Performance

- Roraima (RR) recorded the highest average delivery time at 29.34 days.
- São Paulo (SP) recorded the lowest average delivery time at 8.70 days.
- Acre (AC) had the most negative average difference between actual and estimated delivery dates, at -20.73 days.

Negative differences indicate that orders arrived earlier than estimated.

### F. Payment Analysis

- Credit card was the most frequently used payment method in the monthly payment analysis.
- One-installment payments were the most common, accounting for 49,060 orders.
- Two-installment payments accounted for 12,389 orders, followed by three-installment payments with 10,443 orders.

## 7. Actionable Insights & Business Recommendations

### 1. Strengthen Operations in High-Demand States

São Paulo accounts for approximately 42% of the customer base.

**Recommendation:** Prioritize inventory availability, warehouse capacity and delivery infrastructure in high-demand states.

### 2. Improve Regional Logistics

Some states experience considerably higher freight charges and longer delivery times.

**Recommendation:** Investigate logistics costs, explore regional distribution partnerships and evaluate opportunities to improve delivery efficiency in remote regions.

### 3. Optimize Marketing Around Customer Activity

Afternoon recorded the highest number of orders, while August was the busiest month in the monthly analysis.

**Recommendation:** Align marketing campaigns, customer support and operational resources with peak purchasing periods.

### 4. Support Business Growth

Payment value increased by approximately 136.98% between January–August 2017 and January–August 2018.

**Recommendation:** Strengthen inventory planning and logistics capacity to support increasing business demand.

### 5. Improve Delivery Estimates

Some states received orders significantly earlier than their estimated delivery dates.

**Recommendation:** Use historical delivery performance to improve estimated delivery dates and provide customers with more accurate delivery expectations.

### 6. Maintain Flexible Payment Options

One-installment payments were the most popular option, although customers also used multiple installment plans.

**Recommendation:** Continue supporting convenient single-payment options while maintaining flexible installment choices.

## 8. Conclusion

This SQL analysis provided insights into Target Brazil's e-commerce operations, customer distribution, purchasing trends, sales performance, freight costs, delivery efficiency and payment preferences.

The findings highlight opportunities to improve logistics, optimize regional operations, support business growth and enhance the overall customer experience.

Through this project, I applied SQL concepts including data exploration, aggregation, joins, subqueries and date functions to solve practical business problems and generate data-driven recommendations.
