-- 1. Create a view combining customer orders and products
CREATE VIEW customer_orders AS
SELECT
    customers.first_name,
    customers.last_name,
    orders.order_id,
    products.product_name,
    order_items.quantity,
    order_items.unit_price
FROM customers
JOIN orders
    ON customers.customer_id = orders.customer_id
JOIN order_items
    ON orders.order_id = order_items.order_id
JOIN products
    ON order_items.product_id = products.product_id;


-- 2. Create an index on customer emails
CREATE INDEX idx_customers_email
ON customers(email);
