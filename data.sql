
-- Insert Customers
INSERT INTO customers (first_name, last_name, email, city, created_at) VALUES
('Anna', 'Koval', 'anna@gmail.com', 'Kyiv', '2024-01-10'),
('Oleh', 'Melnyk', 'oleh@gmail.com', 'Lviv', '2024-02-15'),
('Iryna', 'Shevchenko', 'iryna@gmail.com', 'Odesa', '2024-03-05');


-- Insert Products
INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 25000.00),
('Phone', 'Electronics', 15000.00),
('Headphones', 'Accessories', 2000.00),
('Keyboard', 'Accessories', 1200.00);


-- Insert Orders
INSERT INTO orders (customer_id, order_date) VALUES
(1, '2024-04-01'),
(2, '2024-04-03'),
(1, '2024-04-10');


-- Insert Order Items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 4, 3);
