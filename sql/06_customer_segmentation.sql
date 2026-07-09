USE ecommerce_order_analytics;

-- Query 1: Customer segmentation by spending
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ROUND(SUM(oi.total_price), 2) AS total_spent,
    COUNT(DISTINCT o.order_id) AS total_orders,
    CASE
        WHEN SUM(oi.total_price) >= 200000 THEN 'Premium Customer'
        WHEN SUM(oi.total_price) >= 100000 THEN 'High Value Customer'
        WHEN SUM(oi.total_price) >= 50000 THEN 'Medium Value Customer'
        ELSE 'Low Value Customer'
    END AS customer_segment
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 50;

-- Query 2: Segment-wise customer count
WITH customer_segments AS (
    SELECT
        c.customer_id,
        CASE
            WHEN SUM(oi.total_price) >= 200000 THEN 'Premium Customer'
            WHEN SUM(oi.total_price) >= 100000 THEN 'High Value Customer'
            WHEN SUM(oi.total_price) >= 50000 THEN 'Medium Value Customer'
            ELSE 'Low Value Customer'
        END AS customer_segment
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_customers DESC;

-- Query 3: RFM analysis
WITH rfm AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        DATEDIFF((SELECT MAX(order_date) FROM orders), MAX(o.order_date)) AS recency,
        COUNT(DISTINCT o.order_id) AS frequency,
        ROUND(SUM(oi.total_price), 2) AS monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, customer_name
)
SELECT
    *,
    CASE
        WHEN recency <= 30 AND frequency >= 5 AND monetary >= 100000 THEN 'Best Customer'
        WHEN recency <= 60 AND frequency >= 3 THEN 'Loyal Customer'
        WHEN recency > 180 THEN 'At Risk'
        ELSE 'Regular Customer'
    END AS rfm_segment
FROM rfm
ORDER BY monetary DESC
LIMIT 50;

-- Query 4: New customers by month
SELECT
    DATE_FORMAT(signup_date, '%Y-%m') AS signup_month,
    COUNT(*) AS new_customers
FROM customers
GROUP BY DATE_FORMAT(signup_date, '%Y-%m')
ORDER BY signup_month;

-- Query 5: City-wise customer value
SELECT
    c.city,
    c.state,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(SUM(oi.total_price), 2) AS total_revenue,
    ROUND(SUM(oi.total_price) / COUNT(DISTINCT c.customer_id), 2) AS revenue_per_customer
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city, c.state
ORDER BY revenue_per_customer DESC;