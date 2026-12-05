
-- Purpose: Analyse historical customer lifetime value
-- Measure: Observed customer spend in BRL
-- This is not predicted lifetime value or profit.

WITH customer_value AS (
    SELECT
        customer_unique_id,
        COUNT(*) AS total_orders,
        SUM(order_value) AS historical_clv
    FROM customer_orders
    GROUP BY customer_unique_id
),

ranked_customers AS (
    SELECT
        *,
        NTILE(10) OVER (
            ORDER BY historical_clv DESC, customer_unique_id
        ) AS value_decile
    FROM customer_value
),

decile_summary AS (
    SELECT
        value_decile,
        COUNT(*) AS customers,
        ROUND(AVG(historical_clv), 2) AS avg_clv,
        MIN(historical_clv) AS min_clv,
        MAX(historical_clv) AS max_clv,
        SUM(historical_clv) AS total_spend,
        ROUND(AVG(total_orders), 2) AS avg_orders
    FROM ranked_customers
    GROUP BY value_decile
)

SELECT
    *,
    ROUND(
        100.0 * total_spend / SUM(total_spend) OVER (),
        2
    ) AS spend_share_pct,
    ROUND(
        100.0 * SUM(total_spend) OVER (
            ORDER BY value_decile
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) / SUM(total_spend) OVER (),
        2
    ) AS cumulative_spend_share_pct
FROM decile_summary
ORDER BY value_decile;
