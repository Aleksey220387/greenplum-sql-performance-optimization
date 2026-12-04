DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id BIGINT,
    customer_name VARCHAR(100),
    registration_date DATE
)
DISTRIBUTED BY (customer_id);

CREATE TABLE orders (
    order_id BIGINT,
    customer_id BIGINT,
    order_date DATE,
    status VARCHAR(20)
)
DISTRIBUTED BY (order_id);

CREATE TABLE order_items (
    order_item_id BIGINT,
    order_id BIGINT,
    product_id BIGINT,
    quantity INTEGER,
    unit_price NUMERIC(12, 2)
)
DISTRIBUTED BY (order_id);
