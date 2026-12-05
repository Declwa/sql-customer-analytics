
-- Purpose: Establish query performance before indexing
-- Business case: Retrieve completed orders within a date range
-- Remove the experimental index to reproduce the baseline
DROP INDEX IF EXISTS idx_orders_delivered_purchase;
-- Refresh PostgreSQL planner statistics
ANALYZE orders;

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    order_id,
    customer_id,
    order_purchase_timestamp
FROM orders
WHERE order_status = 'delivered'
  AND order_purchase_timestamp >= TIMESTAMP '2018-06-01'
  AND order_purchase_timestamp < TIMESTAMP '2018-06-08'
ORDER BY order_purchase_timestamp;
