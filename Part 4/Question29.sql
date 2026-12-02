DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    total_amount DECIMAL(10,2),
    delivery_charge DECIMAL(10,2),
    order_status VARCHAR(30)
);
INSERT INTO orders(order_id, customer_name, total_amount, delivery_charge, order_status) 
VALUES
(4001, 'Arun Kumar', 850.00, 50.00, 'Confirmed'),
(4002, 'Priya Devi', 1500.00, 50.00, 'Confirmed'),
(4003, 'Karthik Raj', 3200.00, 50.00, 'Shipped'),
(4004, 'Meena Sharma', 6200.00, 0.00, 'Confirmed'),
(4005, 'Suresh Kumar', 5000.00, 50.00, 'Processing'),
(4006, 'Divya Raj', 750.00, 50.00, 'Confirmed');
UPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000 AND 5000;
SELECT * FROM orders;