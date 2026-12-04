CREATE TEMP TABLE baseline_result AS
SELECT
    o.customer_id,
    COUNT(*) AS orders_count,
    SUM(
        (
            SELECT SUM(oi.quantity * oi.unit_price)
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

CREATE TEMP TABLE optimized_result AS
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

-- Check differences
SELECT *
FROM baseline_result
EXCEPT
SELECT *
FROM optimized_result;

SELECT *
FROM optimized_result
EXCEPT
SELECT *
FROM baseline_result;
