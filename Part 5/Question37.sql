DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);
INSERT INTO customers (customer_id, customer_name) 
VALUES
(201, 'Arun'),
(202, 'Priya'),
(203, 'Meena'),
(204, 'Ravi');
INSERT INTO orders (order_id, customer_id, amount) 
VALUES
(1001, 201, 2500.00),
(1002, 201, 3500.00),
(1003, 202, 4200.00),
(1004, 203, 1800.00);
SELECT c.customer_name, o.order_id FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;