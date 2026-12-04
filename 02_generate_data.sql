-- 100 000 customers
INSERT INTO customers
SELECT
    id,
    'Customer_' || id,
    DATE '2022-01-01'
        + (random() * 1000)::INTEGER
FROM generate_series(1, 100000) AS id;

-- 1 000 000 orders
INSERT INTO orders
SELECT
    id,
    (random() * 99999 + 1)::BIGINT,
    DATE '2024-01-01'
        + (random() * 730)::INTEGER,
    CASE
        WHEN random() < 0.7 THEN 'completed'
        WHEN random() < 0.85 THEN 'cancelled'
        ELSE 'pending'
    END
FROM generate_series(1, 1000000) AS id;

-- 3 000 000 order items
INSERT INTO order_items
SELECT
    (o.order_id * 10 + n)::BIGINT,
    o.order_id,
    (random() * 10000 + 1)::BIGINT,
    (random() * 5 + 1)::INTEGER,
    (random() * 500 + 10)::NUMERIC(12, 2)
FROM orders o
CROSS JOIN generate_series(1, 3) AS n;

ANALYZE customers;
ANALYZE orders;
ANALYZE order_items;
