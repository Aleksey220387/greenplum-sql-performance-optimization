EXPLAIN ANALYZE
SELECT
    o.customer_id,
    COUNT(*) AS orders_count,
    SUM(oi.total_amount) AS total_revenue
FROM orders o
JOIN (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS total_amount
    FROM order_items
    GROUP BY order_id
) oi
    ON o.order_id = oi.order_id
WHERE
    o.status = 'completed'
    AND o.order_date >= DATE '2025-01-01'
    AND o.order_date < DATE '2025-02-01'
GROUP BY o.customer_id;
