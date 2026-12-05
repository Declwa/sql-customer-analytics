
# Entity Relationship Diagram

The PostgreSQL database contains seven tables.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    ORDERS ||--o{ ORDER_PAYMENTS : receives
    PRODUCTS ||--o{ ORDER_ITEMS : includes
    SELLERS ||--o{ ORDER_ITEMS : supplies
    CATEGORY_TRANSLATION |o..o{ PRODUCTS : translates

    CUSTOMERS {
        varchar customer_id PK
        varchar customer_unique_id
        varchar customer_zip_code_prefix
        text customer_city
        char customer_state
    }

    ORDERS {
        varchar order_id PK
        varchar customer_id FK
        varchar order_status
        timestamp order_purchase_timestamp
    }

    ORDER_ITEMS {
        varchar order_id PK, FK
        integer order_item_id PK
        varchar product_id FK
        varchar seller_id FK
        numeric price
        numeric freight_value
    }

    ORDER_PAYMENTS {
        varchar order_id PK, FK
        integer payment_sequential PK
        varchar payment_type
        integer payment_installments
        numeric payment_value
    }

    PRODUCTS {
        varchar product_id PK
        text product_category_name
    }

    SELLERS {
        varchar seller_id PK
        text seller_city
        char seller_state
    }

    CATEGORY_TRANSLATION {
        text product_category_name PK
        text product_category_name_english
    }
```

## Design notes

- Primary and foreign keys enforce relational integrity.
- Order items and payments use composite primary keys.
- Customer unique IDs identify customers across transactions.
- Category translation is a logical relationship without
  an enforced foreign key.
- Only selected attributes are displayed for readability.
- Monetary values use NUMERIC to preserve precision.
