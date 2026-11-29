CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    order_year INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL
);
INSERT INTO Orders (order_id, customer_name, order_year, total_amount)
VALUES
(701, 'Arun', 2025, 4500.00),
(702, 'Priya', 2024, 6000.00),
(703, 'Karthik', 2025, 12000.00),
(704, 'Meena', 2025, 8500.00),
(705, 'Rahul', 2025, 1500.00),
(706, 'Divya', 2025, 3000.00);
SELECT order_id, customer_name, total_amount FROM Orders
WHERE order_year = 2025 AND total_amount BETWEEN 2000.00 AND 10000.00;