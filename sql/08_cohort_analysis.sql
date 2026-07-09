USE ecommerce_order_analytics;

-- Query 1: Customer cohort month
WITH customer_first_order AS (
    SELECT
        customer_id,
        DATE_FORMAT(MIN(order_date), '%Y-%m') AS cohort_month
    FROM orders
    GROUP BY customer_id
)
SELECT
    cohort_month,
    COUNT(customer_id) AS total_customers
FROM customer_first_order
GROUP BY cohort_month
ORDER BY cohort_month;

-- Query 2: Cohort order activity
WITH customer_first_order AS (
    SELECT
        customer_id,
        DATE_FORMAT(MIN(order_date), '%Y-%m') AS cohort_month
    FROM orders
    GROUP BY customer_id
),
customer_activity AS (
    SELECT
        o.customer_id,
        DATE_FORMAT(o.order_date, '%Y-%m') AS activity_month
    FROM orders o
)
SELECT
    cfo.cohort_month,
    ca.activity_month,
    COUNT(DISTINCT ca.customer_id) AS active_customers
FROM customer_first_order cfo
JOIN customer_activity ca ON cfo.customer_id = ca.customer_id
GROUP BY cfo.cohort_month, ca.activity_month
ORDER BY cfo.cohort_month, ca.activity_month;

-- Query 3: Cohort retention rate
WITH customer_first_order AS (
    SELECT
        customer_id,
        DATE_FORMAT(MIN(order_date), '%Y-%m-01') AS cohort_month
    FROM orders
    GROUP BY customer_id
),
customer_activity AS (
    SELECT
        customer_id,
        DATE_FORMAT(order_date, '%Y-%m-01') AS activity_month
    FROM orders
),
cohort_data AS (
    SELECT
        cfo.cohort_month,
        TIMESTAMPDIFF(
            MONTH,
            STR_TO_DATE(cfo.cohort_month, '%Y-%m-%d'),
            STR_TO_DATE(ca.activity_month, '%Y-%m-%d')
        ) AS month_number,
        COUNT(DISTINCT ca.customer_id) AS active_customers
    FROM customer_first_order cfo
    JOIN customer_activity ca ON cfo.customer_id = ca.customer_id
    GROUP BY cfo.cohort_month, month_number
),
cohort_size AS (
    SELECT
        cohort_month,
        active_customers AS cohort_customers
    FROM cohort_data
    WHERE month_number = 0
)
SELECT
    cd.cohort_month,
    cd.month_number,
    cd.active_customers,
    cs.cohort_customers,
    ROUND((cd.active_customers / cs.cohort_customers) * 100, 2) AS retention_rate
FROM cohort_data cd
JOIN cohort_size cs ON cd.cohort_month = cs.cohort_month
ORDER BY cd.cohort_month, cd.month_number;