-- 1. Retrieve all customers
SELECT * FROM customers;

-- 2. Retrieve specific customer information
SELECT first_name, last_name, email
FROM customers;

-- 3. Filter customers by city
SELECT *
FROM customers
WHERE city = 'London';

-- 4. Sort products by price
SELECT product_name, price
FROM products
ORDER BY price DESC;

-- 5. Find products costing more than $200
SELECT product_name, price
FROM products
WHERE price > 200
ORDER BY price DESC;

-- 6. Count customers
SELECT COUNT(*)
FROM customers;

-- 7. Calculate average product price
SELECT AVG(price)
FROM products;

-- 8. Calculate total stock
SELECT SUM(stock_quantity)
FROM products;

-- 9. Find minimum and maximum prices
SELECT MIN(price), MAX(price)
FROM products;

-- 10. Count products by category
SELECT category, COUNT(*)
FROM products
GROUP BY category;

-- 11. Join customers and orders
SELECT
    customers.first_name,
    customers.last_name,
    orders.order_id,
    orders.status
FROM orders
JOIN customers
    ON orders.customer_id = customers.customer_id;

-- 12. LEFT JOIN
SELECT
    customers.first_name,
    customers.last_name,
    orders.order_id,
    orders.status
FROM customers
LEFT JOIN orders
    ON customers.customer_id = orders.customer_id;

-- 13. RIGHT JOIN
SELECT
    customers.first_name,
    customers.last_name,
    orders.order_id,
    orders.status
FROM customers
RIGHT JOIN orders
    ON customers.customer_id = orders.customer_id;

-- 14. Join all four tables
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

-- 15. Query our saved view
SELECT * FROM customer_orders;

-- 16. Search customer by email
SELECT *
FROM customers
WHERE email = 'john.smith@email.com';
