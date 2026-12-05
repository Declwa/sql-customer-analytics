
-- Purpose: Establish a consistent customer analytics population
-- Grain: One row per delivered order
-- Currency: Brazilian real (BRL)

CREATE OR REPLACE VIEW customer_orders AS

WITH payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_value
    FROM order_payments
    GROUP BY order_id
),

item_totals AS (
    SELECT
        order_id,
        COUNT(*) AS item_count,
        SUM(price) AS merchandise_value,
        SUM(freight_value) AS freight_value
    FROM order_items
    GROUP BY order_id
)

SELECT
    o.order_id,
    c.customer_unique_id,
    c.customer_state,
    o.order_purchase_timestamp,
    o.order_purchase_timestamp::DATE AS order_date,
    DATE_TRUNC('month', o.order_purchase_timestamp)::DATE
        AS order_month,
    p.order_value,
    i.item_count,
    i.merchandise_value,
    i.freight_value
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN payment_totals p
    ON o.order_id = p.order_id
INNER JOIN item_totals i
    ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
  AND p.order_value > 0;

-- Validate the analytical population
SELECT
    COUNT(*) AS eligible_orders,
    COUNT(DISTINCT order_id) AS distinct_orders,
    COUNT(DISTINCT customer_unique_id) AS unique_customers,
    SUM(order_value) AS total_customer_spend,
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order
FROM customer_orders;
