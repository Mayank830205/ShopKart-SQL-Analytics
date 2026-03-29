# 🛒 ShopKart E-Commerce SQL Analytics Project

## 📌 Project Overview

This project simulates a real-world e-commerce business scenario using SQL. The goal is to analyze business performance and generate actionable insights.

## 🎯 Objectives

* Analyze revenue and profit
* Identify top customers
* Evaluate product and category performance
* Track monthly growth trends

## 🗄️ Database Schema

The project uses 5 tables:

* Customers
* Orders
* Order Items
* Products
* Categories

## 🧩 ER Diagram

The following diagram represents the database schema and relationships between tables:

![ER Diagram](er_diagram.png)

### 🔗 Relationships

* Customers → Orders (1:M)
* Orders → Order_Items (1:M)
* Products → Order_Items (1:M)
* Categories → Products (1:M)


## 🔍 Key Analyses

* Total number of orders
* Quantity sold per product
* Revenue per city
* Profit per product and category
* Repeat customer analysis
* Monthly order trends

## 💡 Key Insights

* High revenue does not always mean high profit
* Electronics category contributes most to profit
* Repeat customers drive business growth

## 🛠️ Tools Used

* MySQL
* SQL (JOIN, GROUP BY, HAVING, Subqueries)

## 🚀 How to Run

1. Run `schema.sql`
2. Run `data.sql`
3. Run `queries.sql`
