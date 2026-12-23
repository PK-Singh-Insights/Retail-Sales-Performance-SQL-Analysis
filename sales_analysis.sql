-- =====================================================
-- Retail Sales Performance & Customer Analysis (SQL)
-- Author: Praveen Kumar Singh
-- =====================================================

-- 1. Monthly Revenue & Order Volume Trend
SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    COUNT(DISTINCT order_id)        AS total_orders,
    SUM(quantity * unit_price)      AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY 1
ORDER BY 1;

-- 2. Top 5 Product Categories by Revenue & Margin Share
WITH category_sales AS (
    SELECT
        p.category,
        SUM(oi.quantity * oi.unit_price)                    AS revenue,
        SUM(oi.quantity * (oi.unit_price - p.cost_price))   AS gross_profit
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY p.category
)
SELECT
    category,
    revenue,
    gross_profit,
    ROUND((gross_profit * 100.0) / NULLIF(revenue, 0), 2) AS margin_pct
FROM category_sales
ORDER BY revenue DESC
LIMIT 5;

-- 3. Customer Retention: Repeat vs. One-Time Buyers
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM orders
    WHERE order_status = 'Completed'
    GROUP BY customer_id
)
SELECT
    CASE WHEN order_count > 1 THEN 'Repeat Buyer' ELSE 'One-Time Buyer' END AS customer_type,
    COUNT(*)                                                                AS customer_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2)                      AS share_pct
FROM customer_orders
GROUP BY 1;

-- 4. Regional Revenue Ranking using Window Functions
SELECT
    c.region,
    SUM(oi.quantity * oi.unit_price) AS regional_revenue,
    RANK() OVER (ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS revenue_rank
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Completed'
GROUP BY c.region;
