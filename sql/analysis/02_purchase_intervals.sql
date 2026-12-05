
-- Purpose: Analyse customer purchase sequences and intervals

WITH purchase_sequence AS (
    SELECT
        customer_unique_id,
        order_id,
        order_date,
        order_value,

        ROW_NUMBER() OVER customer_window
            AS purchase_number,

        LAG(order_date) OVER customer_window
            AS previous_purchase_date,

        LEAD(order_date) OVER customer_window
            AS next_purchase_date

    FROM customer_orders

    WINDOW customer_window AS (
        PARTITION BY customer_unique_id
        ORDER BY order_purchase_timestamp, order_id
    )
),

purchase_intervals AS (
    SELECT
        *,
        order_date - previous_purchase_date
            AS days_since_previous_purchase
    FROM purchase_sequence
)

SELECT
    purchase_number,
    COUNT(*) AS purchases,
    ROUND(AVG(order_value), 2) AS avg_order_value,
    ROUND(AVG(days_since_previous_purchase), 2)
        AS avg_days_between_purchases,
    ROUND(
        100.0 * COUNT(next_purchase_date) / COUNT(*), 2
    ) AS subsequent_purchase_rate_pct
FROM purchase_intervals
GROUP BY purchase_number
ORDER BY purchase_number;
