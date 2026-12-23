
-- 1. Insert customers
INSERT INTO customers (first_name, last_name, email, city)
VALUES
    ('John', 'Smith', 'john.smith@email.com', 'New York'),
    ('Sarah', 'Johnson', 'sarah.j@email.com', 'London'),
    ('Michael', 'Brown', 'michael.b@email.com', 'Toronto'),
    ('Emma', 'Wilson', 'emma.w@email.com', 'Paris'),
    ('David', 'Garcia', 'david.g@email.com', 'Madrid');

-- 2. Insert products
INSERT INTO products (product_name, category, price, stock_quantity)
VALUES
    ('MacBook Pro', 'Laptops', 1999.99, 10),
    ('iPhone 17', 'Smartphones', 999.99, 20),
    ('Sony WH-1000XM6', 'Headphones', 399.99, 15),
    ('Samsung T7 SSD', 'Storage', 149.99, 25),
    ('Logitech MX Master 3S', 'Accessories', 99.99, 30);

-- 3. Insert orders
INSERT INTO orders (customer_id, status)
VALUES
    (1, 'Completed'),
    (2, 'Pending'),
    (3, 'Shipped');

-- 4. Insert order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 1999.99),
    (1, 5, 1, 99.99),
    (2, 2, 1, 999.99),
    (3, 3, 2, 399.99),
    (3, 4, 1, 149.99);
