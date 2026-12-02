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
INSERT INTO customers(customer_id, customer_name) 
VALUES
(801, 'Arun'),
(802, 'Priya'),
(803, 'Meena'),
(804, 'Ravi');
INSERT INTO orders(order_id, customer_id, amount) 
VALUES
(8011, 801, 2500.00),
(8012, 801, 3500.00),
(8013, 802, 4200.00),
(8014, 803, 1800.00);
SELECT c.customer_name, COUNT(o.order_id) AS order_count,mCAST(COALESCE(SUM(o.amount), 0) AS DECIMAL(10,2)) AS total_spending FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;