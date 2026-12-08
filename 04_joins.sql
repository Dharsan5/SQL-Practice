USE sql_practice;

-- INNER JOIN: rows with matching records in both tables
SELECT o.order_id, c.full_name, o.order_date, o.status
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id;

-- Join three tables to show order line details
SELECT
    o.order_id,
    c.full_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN order_items AS oi ON o.order_id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.product_id;

-- LEFT JOIN: include customers even if they have no orders
SELECT c.customer_id, c.full_name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id;

-- Find customers who have not placed an order
SELECT c.customer_id, c.full_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- RIGHT JOIN: include every product, even if it has not been ordered
SELECT p.product_name, oi.order_id, oi.quantity
FROM order_items AS oi
RIGHT JOIN products AS p
    ON oi.product_id = p.product_id
ORDER BY p.product_id;
