USE sql_practice;

INSERT INTO customers (full_name, email, city) VALUES
('Aarav Kumar', 'aarav@example.com', 'Chennai'),
('Diya Sharma', 'diya@example.com', 'Coimbatore'),
('Rohan Patel', 'rohan@example.com', 'Bengaluru'),
('Meera Iyer', 'meera@example.com', 'Chennai'),
('Arjun Das', 'arjun@example.com', 'Hyderabad'),
('Nila Raj', 'nila@example.com', 'Coimbatore');

INSERT INTO products (product_name, category, price, stock_quantity) VALUES
('Laptop', 'Electronics', 55000.00, 12),
('Wireless Mouse', 'Electronics', 750.00, 80),
('Keyboard', 'Electronics', 1500.00, 45),
('Office Chair', 'Furniture', 6500.00, 20),
('Notebook Pack', 'Stationery', 250.00, 100),
('Desk Lamp', 'Furniture', 1800.00, 30),
('Pen Set', 'Stationery', 120.00, 150);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-01-10', 'Delivered'),
(2, '2026-01-12', 'Shipped'),
(1, '2026-02-03', 'Pending'),
(3, '2026-02-05', 'Delivered'),
(4, '2026-02-10', 'Cancelled'),
(5, '2026-02-14', 'Delivered');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 55000.00),
(1, 2, 2, 750.00),
(2, 4, 1, 6500.00),
(2, 5, 4, 250.00),
(3, 3, 1, 1500.00),
(4, 2, 1, 750.00),
(4, 7, 3, 120.00),
(5, 6, 1, 1800.00),
(6, 1, 1, 55000.00),
(6, 5, 2, 250.00);
