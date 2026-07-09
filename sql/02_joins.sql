USE ecommerce_order_analytics;

-- ======================================================
-- Query 1 : Customer Orders
-- ======================================================

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC
LIMIT 20;


-- ======================================================
-- Query 2 : Complete Order Details
-- ======================================================

SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
    pr.product_name,
    pr.category,
    oi.quantity,
    oi.unit_price,
    oi.total_price,
    o.order_status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products pr
ON oi.product_id = pr.product_id
ORDER BY o.order_id
LIMIT 20;


-- ======================================================
-- Query 3 : Customer Payment Details
-- ======================================================

SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
    o.order_id,
    p.payment_method,
    p.payment_status,
    p.amount,
    p.payment_date
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN payments p
ON o.order_id = p.order_id
ORDER BY p.amount DESC
LIMIT 20;


-- ======================================================
-- Query 4 : Returned Orders with Customer Details
-- ======================================================

SELECT
    r.return_id,
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
    r.return_reason,
    r.refund_amount,
    r.return_date
FROM returns r
JOIN orders o
ON r.order_id = o.order_id
JOIN customers c
ON o.customer_id = c.customer_id
ORDER BY r.refund_amount DESC
LIMIT 20;


-- ======================================================
-- Query 5 : Product Sales Details
-- ======================================================

SELECT
    pr.product_id,
    pr.product_name,
    pr.category,
    oi.order_id,
    oi.quantity,
    oi.total_price
FROM products pr
JOIN order_items oi
ON pr.product_id = oi.product_id
ORDER BY oi.total_price DESC
LIMIT 20;


-- ======================================================
-- Query 6 : Orders with Payment and Return Status
-- ======================================================

SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
    o.order_status,
    p.payment_status,
    p.payment_method,
    p.amount,
    r.return_reason,
    r.refund_amount
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN payments p
ON o.order_id = p.order_id
LEFT JOIN returns r
ON o.order_id = r.order_id
LIMIT 20;