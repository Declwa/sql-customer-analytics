
-- Purpose: Identify data quality issues before customer analysis

-- 1. Missing customer identifiers
SELECT COUNT(*) AS missing_customer_ids
FROM customers
WHERE customer_unique_id IS NULL
   OR TRIM(customer_unique_id) = '';

-- 2. Customer identity and repeat purchasing potential
SELECT
    COUNT(*) AS customer_records,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;

-- 3. Order status distribution
SELECT
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- 4. Dataset observation period
SELECT
    MIN(order_purchase_timestamp) AS first_order,
    MAX(order_purchase_timestamp) AS last_order
FROM orders;

-- 5. Orders without associated items
SELECT COUNT(*) AS orders_without_items
FROM orders o
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.order_id = o.order_id
);

-- 6. Orders without associated payments
SELECT COUNT(*) AS orders_without_payments
FROM orders o
WHERE NOT EXISTS (
    SELECT 1
    FROM order_payments op
    WHERE op.order_id = o.order_id
);

-- 7. Delivered orders missing delivery timestamps
SELECT COUNT(*) AS missing_delivery_dates
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;

-- 8. Products without category translations
SELECT COUNT(*) AS missing_category_translations
FROM products p
LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
WHERE ct.product_category_name IS NULL;

-- 9. Invalid delivery chronology
SELECT COUNT(*) AS invalid_delivery_dates
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;

-- 10. Orders with zero total payment
SELECT COUNT(*) AS zero_payment_orders
FROM (
    SELECT order_id
    FROM order_payments
    GROUP BY order_id
    HAVING SUM(payment_value) = 0
) AS zero_payments;
