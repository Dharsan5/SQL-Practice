USE sql_practice;

-- Aggregate functions
SELECT
    COUNT(*) AS total_products,
    MIN(price) AS lowest_price,
    MAX(price) AS highest_price,
    AVG(price) AS average_price,
    SUM(stock_quantity) AS total_stock
FROM products;

-- GROUP BY: number of customers in each city
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;

-- GROUP BY with SUM: total value per order
SELECT
    order_id,
    SUM(quantity * unit_price) AS order_total
FROM order_items
GROUP BY order_id
ORDER BY order_total DESC;

-- GROUP BY with HAVING: categories with average price above 1000
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 1000;

-- Count orders by status
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
HAVING COUNT(*) >= 1
ORDER BY order_count DESC;

-- Customer-wise spending (excluding cancelled orders)
SELECT
    c.customer_id,
    c.full_name,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spending
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
    AND o.status <> 'Cancelled'
LEFT JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spending DESC;
