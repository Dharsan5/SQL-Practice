USE sql_practice;

-- Scalar subquery: products priced above the average price
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- IN subquery: customers who have placed at least one order
SELECT full_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

-- NOT IN subquery: customers who have never placed an order
SELECT full_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);

-- Correlated subquery: products priced above their category average
SELECT p1.product_name, p1.category, p1.price
FROM products AS p1
WHERE p1.price > (
    SELECT AVG(p2.price)
    FROM products AS p2
    WHERE p2.category = p1.category
);

-- EXISTS: customers with a delivered order
SELECT c.full_name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
      AND o.status = 'Delivered'
);
