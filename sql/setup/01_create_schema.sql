
-- Project: Advanced SQL Customer Analytics
-- Dataset: Olist Brazilian E-Commerce
-- Purpose: Create the relational database schema

BEGIN;

-- 1. Product category translations
CREATE TABLE category_translation (
    product_category_name TEXT PRIMARY KEY,
    product_category_name_english TEXT NOT NULL
);

-- 2. Customers
CREATE TABLE customers (
    customer_id VARCHAR(32) PRIMARY KEY,
    customer_unique_id VARCHAR(32) NOT NULL,
    customer_zip_code_prefix VARCHAR(5),
    customer_city TEXT,
    customer_state CHAR(2)
);

-- 3. Sellers
CREATE TABLE sellers (
    seller_id VARCHAR(32) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(5),
    seller_city TEXT,
    seller_state CHAR(2)
);

-- 4. Products
CREATE TABLE products (
    product_id VARCHAR(32) PRIMARY KEY,
    product_category_name TEXT,
    product_name_length INTEGER,
    product_description_length INTEGER,
    product_photos_qty INTEGER,
    product_weight_g INTEGER,
    product_length_cm INTEGER,
    product_height_cm INTEGER,
    product_width_cm INTEGER
);

-- 5. Orders
CREATE TABLE orders (
    order_id VARCHAR(32) PRIMARY KEY,
    customer_id VARCHAR(32) NOT NULL
        REFERENCES customers(customer_id),
    order_status VARCHAR(20) NOT NULL,
    order_purchase_timestamp TIMESTAMP NOT NULL,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

-- 6. Order items
CREATE TABLE order_items (
    order_id VARCHAR(32) NOT NULL
        REFERENCES orders(order_id),
    order_item_id INTEGER NOT NULL
        CHECK (order_item_id > 0),
    product_id VARCHAR(32) NOT NULL
        REFERENCES products(product_id),
    seller_id VARCHAR(32) NOT NULL
        REFERENCES sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(12, 2) NOT NULL
        CHECK (price >= 0),
    freight_value NUMERIC(12, 2) NOT NULL
        CHECK (freight_value >= 0),
    PRIMARY KEY (order_id, order_item_id)
);

-- 7. Order payments
CREATE TABLE order_payments (
    order_id VARCHAR(32) NOT NULL
        REFERENCES orders(order_id),
    payment_sequential INTEGER NOT NULL,
    payment_type VARCHAR(30) NOT NULL,
    payment_installments INTEGER
        CHECK (payment_installments >= 0),
    payment_value NUMERIC(12, 2) NOT NULL
        CHECK (payment_value >= 0),
    PRIMARY KEY (order_id, payment_sequential)
);

COMMIT;
