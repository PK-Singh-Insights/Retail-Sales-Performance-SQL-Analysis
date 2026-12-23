# 📊 Retail Sales Performance & Customer Analysis (SQL)

A structured SQL analytics project that transforms transactional retail tables into clear revenue trends, category margins, retention splits, and regional rankings.

---

## ⚠️ Note
This repository includes SQL scripts and documentation for portfolio demonstration purposes. No proprietary company data is included.

---

## 📌 Overview
Retail teams often struggle to separate order volume from true profitability when sales records span multiple categories, regions, and statuses.

This project builds a clean SQL query set to:
- Track **completed order volume and revenue** over time
- Measure **product category profitability and margin share**
- Separate **repeat buyers from one-time buyers**
- Rank **regional revenue performance**

---

## 🚀 Key Highlights
- Filtered transactional records to **completed orders** for accurate reporting
- Built **CTEs** for multi-step category margin and customer frequency logic
- Used **window functions** (`RANK()`, `SUM() OVER ()`) for rankings and share splits
- Applied **conditional segmentation** (`CASE WHEN`) for buyer retention analysis

---

## 🏗️ SQL Components
- **Joins & Filtering:** `orders`, `order_items`, `products`, `customers`
- **CTEs (`WITH`):** `category_sales`, `customer_orders`
- **Window Functions:** Regional revenue ranking and customer share percentage
- **Aggregations:** Monthly rollups, gross profit, and margin calculations

---

## 📊 Analysis Covered
- **Revenue Analysis:** Monthly order counts and total revenue
- **Product & Margin Analysis:** Top 5 categories by revenue and gross profit margin %
- **Customer Retention:** Repeat vs. one-time buyer breakdown
- **Regional Analysis:** Region-wise revenue ranking

---

## 🛠️ Tools & Technologies
- SQL (Joins, CTEs, Window Functions, Aggregations)
- Relational Data Modeling (Fact & Dimension Tables)
- Business Data Analysis

---

## 🎯 Business Problem
Raw order tables do not directly answer which categories protect margins, which regions lead sales, or how reliant revenue is on repeat customers. This project structures those answers into repeatable queries.

---

## 💡 Business Recommendations
- Prioritize high-margin categories in promotions and inventory planning
- Build retention campaigns targeting one-time buyers to convert them into repeat orders
- Review lower-ranked regions for pricing, fulfillment, or channel gaps

---

## 📬 Contact
**Praveen Kumar Singh**  
📍 Bengaluru, India  
💻 GitHub: https://github.com/PK-Singh-Insights
