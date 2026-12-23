# Retail Sales Performance & Customer Analysis (SQL)

An end-to-end SQL analysis project exploring monthly revenue trends, product category profitability, customer retention, and regional performance using relational tables.

## Objective
Answer core business questions for a retail store dataset:
- How are monthly revenue and order volumes trending over time?
- Which product categories drive the highest revenue and gross profit margin?
- What percentage of customers are repeat buyers versus one-time buyers?
- How do regions rank in total sales performance?

## Schema Assumed
- `orders` (`order_id`, `customer_id`, `order_date`, `order_status`)
- `order_items` (`order_id`, `product_id`, `quantity`, `unit_price`)
- `products` (`product_id`, `category`, `cost_price`)
- `customers` (`customer_id`, `region`)

## Key SQL Concepts Used
- **Joins & Filtering:** Combining transactional and dimension tables while filtering for completed orders
- **CTEs (`WITH`):** Structuring multi-step aggregations for category margins and customer order counts
- **Window Functions:** `RANK()` for regional performance ranking and `SUM() OVER ()` for retention share percentage
- **Conditional Logic:** `CASE WHEN` statements to segment repeat vs. one-time buyers

## File Included
- `sales_analysis.sql` — All analytical queries organized by business question
