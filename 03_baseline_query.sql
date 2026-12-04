EXPLAIN ANALYZE
SELECT
    o.customer_id,
    COUNT(*) AS orders_count,
    SUM(
        (
            SELECT SUM(
                oi.quantity * oi.unit_price
            )
            FROM order_items oi
            WHERE oi.order_id = o.order_id
        )
    ) AS total_revenue
FROM orders o
WHERE
    o.status = 'completed'
    AND DATE_TRUNC('month', o.order_date)
        = TIMESTAMP '2025-01-01 00:00:00'
GROUP BY o.customer_id;
