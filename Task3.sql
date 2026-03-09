-- Create tables
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    attributes JSONB,
    stock_quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2),
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_time DECIMAL(10,2) NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert values into users
INSERT INTO users (name, email) VALUES
('John Doe', 'john@example.com'),
('Jane Smith', 'jane@example.com'),
('Bob Johnson', 'bob@example.com');

-- Insert values into products (with JSONB attributes)
INSERT INTO products (name, price, attributes, stock_quantity) VALUES
('Laptop', 999.99, '{"brand": "Dell", "ram": "16GB", "storage": "512GB SSD"}', 10),
('Smartphone', 699.99, '{"brand": "Samsung", "color": "Black", "storage": "128GB"}', 25),
('Headphones', 149.99, '{"brand": "Sony", "type": "Wireless", "color": "White"}', 50),
('T-Shirt', 29.99, '{"brand": "Nike", "size": "L", "color": "Red", "material": "Cotton"}', 100),
('Coffee Maker', 79.99, '{"brand": "Keurig", "type": "Single Serve", "color": "Silver"}', 15);

-- Insert values into orders
INSERT INTO orders (user_id, total_amount, status) VALUES
(1, 1149.98, 'completed'),
(2, 699.99, 'pending'),
(1, 149.99, 'shipped'),
(3, 109.98, 'completed');

-- Insert values into order_items
INSERT INTO order_items (order_id, product_id, quantity, price_at_time) VALUES
(1, 1, 1, 999.99),
(1, 3, 1, 149.99),
(2, 2, 1, 699.99),
(3, 3, 1, 149.99),
(4, 4, 2, 29.99),
(4, 5, 1, 79.99);

-- Insert values into payments
INSERT INTO payments (order_id, amount, payment_method) VALUES
(1, 1149.98, 'credit_card'),
(2, 699.99, 'paypal'),
(3, 149.99, 'credit_card'),
(4, 109.98, 'debit_card');

-- Display all tables
SELECT '--- USERS TABLE ---' AS "";
SELECT * FROM users;

SELECT '--- PRODUCTS TABLE ---' AS "";
SELECT product_id, name, price, attributes, stock_quantity FROM products;

SELECT '--- ORDERS TABLE ---' AS "";
SELECT * FROM orders;

SELECT '--- ORDER ITEMS TABLE ---' AS "";
SELECT * FROM order_items;

SELECT '--- PAYMENTS TABLE ---' AS "";
SELECT * FROM payments;

-- Additional queries to show JSONB capabilities
SELECT '--- PRODUCTS WITH SPECIFIC ATTRIBUTES (BRAND = SONY) ---' AS "";
SELECT name, price, attributes->>'brand' AS brand, attributes->>'color' AS color 
FROM products 
WHERE attributes->>'brand' = 'Sony';

SELECT '--- PRODUCTS WITH STORAGE ATTRIBUTE ---' AS "";
SELECT name, attributes->>'brand' AS brand, attributes->>'storage' AS storage 
FROM products 
WHERE attributes ? 'storage';