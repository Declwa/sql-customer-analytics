
-- Purpose: Optimise completed-order date range queries
-- Strategy: Partial covering B-tree index

CREATE INDEX IF NOT EXISTS idx_orders_delivered_purchase
ON orders (order_purchase_timestamp)
INCLUDE (order_id, customer_id)
WHERE order_status = 'delivered';

-- Refresh planner statistics
ANALYZE orders;

-- Repeat the identical baseline query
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
