USE ecommerce_order_analytics;

-- Query 1: Monthly revenue
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    ROUND(SUM(oi.total_price), 2) AS revenue,
    COUNT(DISTINCT o.order_id) AS orders
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- Query 2: Revenue by category
SELECT
    p.category,
    ROUND(SUM(oi.total_price), 2) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Query 3: Best selling products
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS quantity_sold,
    ROUND(SUM(oi.total_price), 2) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY quantity_sold DESC
LIMIT 20;

-- Query 4: Revenue by payment method
SELECT
    payment_method,
    COUNT(*) AS total_payments,
    ROUND(SUM(amount), 2) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_amount DESC;

-- Query 5: State-wise revenue
SELECT
    c.state,
    ROUND(SUM(oi.total_price), 2) AS revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.state
ORDER BY revenue DESC;