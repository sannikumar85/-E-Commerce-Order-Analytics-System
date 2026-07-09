USE ecommerce_order_analytics;

-- Query 1: Top customers using CTE
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        ROUND(SUM(oi.total_price), 2) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, customer_name
)
SELECT *
FROM customer_revenue
ORDER BY total_spent DESC
LIMIT 10;

-- Query 2: Monthly sales using CTE
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        ROUND(SUM(oi.total_price), 2) AS revenue,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT *
FROM monthly_sales
ORDER BY month;

-- Query 3: Repeat customers using CTE
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS repeat_customers
FROM customer_orders
WHERE order_count > 1;

-- Query 4: High value orders using CTE
WITH order_value AS (
    SELECT
        order_id,
        ROUND(SUM(total_price), 2) AS order_total
    FROM order_items
    GROUP BY order_id
)
SELECT *
FROM order_value
WHERE order_total > 10000
ORDER BY order_total DESC
LIMIT 20;

-- Query 5: Category revenue percentage
WITH category_revenue AS (
    SELECT
        p.category,
        ROUND(SUM(oi.total_price), 2) AS revenue
    FROM products p
    JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.category
),
total_revenue AS (
    SELECT SUM(revenue) AS total FROM category_revenue
)
SELECT
    cr.category,
    cr.revenue,
    ROUND((cr.revenue / tr.total) * 100, 2) AS revenue_percentage
FROM category_revenue cr
CROSS JOIN total_revenue tr
ORDER BY revenue_percentage DESC;