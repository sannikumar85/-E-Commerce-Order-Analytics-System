USE ecommerce_order_analytics;

-- ======================================================
-- Query 1 : Total Records in Every Table
-- ======================================================

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records FROM customers
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Order Items', COUNT(*) FROM order_items
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments
UNION ALL
SELECT 'Returns', COUNT(*) FROM returns;

-- ======================================================
-- Query 2 : Orders by Status
-- ======================================================

SELECT
    order_status,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY order_status
ORDER BY Total_Orders DESC;

-- ======================================================
-- Query 3 : Top 10 Most Expensive Products
-- ======================================================

SELECT
    product_id,
    product_name,
    category,
    price
FROM products
ORDER BY price DESC
LIMIT 10;

-- ======================================================
-- Query 4 : Customers by State
-- ======================================================

SELECT
    state,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY state
ORDER BY Total_Customers DESC;

-- ======================================================
-- Query 5 : Payment Status Summary
-- ======================================================

SELECT
    payment_status,
    COUNT(*) AS Total_Payments,
    ROUND(SUM(amount),2) AS Total_Amount
FROM payments
GROUP BY payment_status;