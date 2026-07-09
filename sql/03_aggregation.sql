USE ecommerce_order_analytics;

-- Query 1 : Revenue by Product Category
SELECT
    pr.category,
    ROUND(SUM(oi.total_price), 2) AS Total_Revenue,
    COUNT(DISTINCT oi.order_id) AS Total_Orders,
    SUM(oi.quantity) AS Total_Quantity_Sold
FROM products pr
JOIN order_items oi
ON pr.product_id = oi.product_id
GROUP BY pr.category
ORDER BY Total_Revenue DESC;


-- Query 2 : Monthly Revenue Trend
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS Month,
    ROUND(SUM(oi.total_price), 2) AS Monthly_Revenue,
    COUNT(DISTINCT o.order_id) AS Total_Orders
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY Month;


-- Query 3 : Top 10 Customers by Revenue
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
    ROUND(SUM(oi.total_price), 2) AS Total_Spent,
    COUNT(DISTINCT o.order_id) AS Total_Orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id, Customer_Name
ORDER BY Total_Spent DESC
LIMIT 10;


-- Query 4 : Average Order Value
SELECT
    ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) AS Average_Order_Value
FROM order_items;


-- Query 5 : State-wise Revenue
SELECT
    c.state,
    ROUND(SUM(oi.total_price), 2) AS Total_Revenue,
    COUNT(DISTINCT o.order_id) AS Total_Orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY c.state
ORDER BY Total_Revenue DESC;