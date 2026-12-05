
-- Purpose: Assess customer inactivity using multiple thresholds
-- Inactivity is a proxy for churn, not confirmed customer loss.
-- Only include customers with sufficient observation time.

WITH parameters AS (
    SELECT DATE '2018-07-31' AS observation_end
),

customer_activity AS (
    SELECT
        co.customer_unique_id,
        MIN(co.order_date) AS first_purchase,
        MAX(co.order_date) AS last_purchase
    FROM customer_orders co
    CROSS JOIN parameters p
    WHERE co.order_date <= p.observation_end
    GROUP BY co.customer_unique_id
),

thresholds AS (
    SELECT UNNEST(ARRAY[90, 180, 365]) AS inactivity_days
),

customer_inactivity AS (
    SELECT
        t.inactivity_days,
        c.customer_unique_id,
        p.observation_end - c.last_purchase AS days_inactive
    FROM customer_activity c
    CROSS JOIN parameters p
    CROSS JOIN thresholds t
    WHERE p.observation_end - c.first_purchase
        >= t.inactivity_days
)

SELECT
    inactivity_days,
    COUNT(*) AS eligible_customers,
    COUNT(*) FILTER (
        WHERE days_inactive >= inactivity_days
    ) AS inactive_customers,
    COUNT(*) FILTER (
        WHERE days_inactive < inactivity_days
    ) AS active_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE days_inactive >= inactivity_days
        ) / COUNT(*), 2
    ) AS inactivity_rate_pct
FROM customer_inactivity
GROUP BY inactivity_days
ORDER BY inactivity_days;
