
-- Purpose: Calculate monthly customer cohort retention
-- Exclude the final, potentially incomplete observation month

WITH monthly_activity AS (
    SELECT DISTINCT
        customer_unique_id,
        order_month
    FROM customer_orders
    WHERE order_month >= DATE '2016-10-01'
      AND order_month < DATE '2018-08-01'
),

customer_cohorts AS (
    SELECT
        customer_unique_id,
        MIN(order_month) AS cohort_month
    FROM monthly_activity
    GROUP BY customer_unique_id
),

cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(*) AS cohort_size
    FROM customer_cohorts
    GROUP BY cohort_month
),

cohort_activity AS (
    SELECT
        c.cohort_month,
        a.order_month,
        COUNT(*) AS active_customers
    FROM monthly_activity a
    INNER JOIN customer_cohorts c
        ON a.customer_unique_id = c.customer_unique_id
    GROUP BY c.cohort_month, a.order_month
),

cohort_calendar AS (
    SELECT
        cs.cohort_month,
        cs.cohort_size,
        gs.activity_month::DATE AS activity_month
    FROM cohort_sizes cs
    CROSS JOIN LATERAL GENERATE_SERIES(
        cs.cohort_month::TIMESTAMP,
        TIMESTAMP '2018-07-01',
        INTERVAL '1 month'
    ) AS gs(activity_month)
)

SELECT
    cc.cohort_month,
    cc.cohort_size,
    cc.activity_month,

    (
        EXTRACT(YEAR FROM AGE(
            cc.activity_month, cc.cohort_month
        )) * 12
        + EXTRACT(MONTH FROM AGE(
            cc.activity_month, cc.cohort_month
        ))
    )::INTEGER AS month_number,

    COALESCE(ca.active_customers, 0)
        AS retained_customers,

    ROUND(
        100.0 * COALESCE(ca.active_customers, 0)
        / cc.cohort_size, 2
    ) AS retention_rate_pct

FROM cohort_calendar cc
LEFT JOIN cohort_activity ca
    ON cc.cohort_month = ca.cohort_month
    AND cc.activity_month = ca.order_month

ORDER BY cc.cohort_month, month_number;
