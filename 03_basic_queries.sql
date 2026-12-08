USE sql_practice;

-- SELECT all columns
SELECT * FROM customers;

-- Select only required columns
SELECT full_name, city FROM customers;

-- WHERE: filter rows
SELECT * FROM products
WHERE price > 1000;

-- AND / OR
SELECT * FROM products
WHERE category = 'Electronics' AND price < 5000;

SELECT * FROM customers
WHERE city = 'Chennai' OR city = 'Coimbatore';

-- DISTINCT: remove duplicate values
SELECT DISTINCT city FROM customers;

-- ORDER BY and LIMIT
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- LIKE: pattern matching
SELECT * FROM customers
WHERE full_name LIKE 'A%';

-- BETWEEN
SELECT * FROM products
WHERE price BETWEEN 500 AND 5000;

-- INSERT example (temporary row)
START TRANSACTION;
INSERT INTO customers (full_name, email, city)
VALUES ('Test User', 'test.user@example.com', 'Madurai');
SELECT * FROM customers WHERE email = 'test.user@example.com';
ROLLBACK;

-- UPDATE example (rolled back)
START TRANSACTION;
UPDATE products
SET price = 800.00
WHERE product_name = 'Wireless Mouse';
SELECT * FROM products WHERE product_name = 'Wireless Mouse';
ROLLBACK;

-- DELETE example (rolled back)
START TRANSACTION;
DELETE FROM customers
WHERE email = 'nila@example.com';
SELECT * FROM customers WHERE email = 'nila@example.com';
ROLLBACK;
