USE ecommerce_order_analytics;

-- Query 1: Final KPI summary
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT ROUND(SUM(total_price), 2) FROM order_items) AS total_revenue,
    (SELECT ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) FROM order_items) AS average_order_value,
    (SELECT COUNT(*) FROM returns) AS total_returns;

-- Query 2: Top 5 customers
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ROUND(SUM(oi.total_price), 2) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- Query 3: Top 5 products
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) AS quantity_sold,
    ROUND(SUM(oi.total_price), 2) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name, p.category
ORDER BY revenue DESC
LIMIT 5;

-- Query 4: Order status dashboard
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Query 5: Payment dashboard
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_amount DESC;

-- Query 6: Return reason dashboard
SELECT
    return_reason,
    COUNT(*) AS total_returns,
    ROUND(SUM(refund_amount), 2) AS total_refund
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;

-- Query 7: Monthly sales dashboard
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    ROUND(SUM(oi.total_price), 2) AS revenue,
    COUNT(DISTINCT o.order_id) AS orders
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- Query 8: Final business summary by category
SELECT
    p.category,
    COUNT(DISTINCT oi.order_id) AS orders,
    SUM(oi.quantity) AS quantity_sold,
    ROUND(SUM(oi.total_price), 2) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;