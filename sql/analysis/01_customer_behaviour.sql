
-- Purpose: Quantify repeat purchasing and customer behaviour

WITH customer_summary AS (
    SELECT
        customer_unique_id,
        COUNT(*) AS total_orders,
        SUM(order_value) AS total_spend,
        MIN(order_date) AS first_purchase,
        MAX(order_date) AS last_purchase
    FROM customer_orders
    GROUP BY customer_unique_id
)

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE total_orders = 1)
        AS single_purchase_customers,
    COUNT(*) FILTER (WHERE total_orders > 1)
        AS repeat_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE total_orders > 1)
        / COUNT(*), 2
    ) AS repeat_purchase_rate_pct,
    ROUND(AVG(total_orders), 2) AS avg_orders_per_customer,
    ROUND(AVG(total_spend), 2) AS avg_customer_spend,
    ROUND(
        AVG(last_purchase - first_purchase)
            FILTER (WHERE total_orders > 1), 2
    ) AS avg_repeat_customer_purchase_span_days
FROM customer_summary;
