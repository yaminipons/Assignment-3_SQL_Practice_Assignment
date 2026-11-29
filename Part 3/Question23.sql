CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    total_orders INT NOT NULL
);
INSERT INTO Customers (customer_id, customer_name, city, total_orders)
VALUES
(801, 'Anitha', 'Chennai', 12),
(802, 'Priya', 'Coimbatore', 8),
(803, 'Karthik', 'Chennai', 15),
(804, 'Meena', 'Madurai', 10),
(805, 'Divya', 'Coimbatore', 7),
(806, 'Arun', 'Chennai', 9);
SELECT customer_id AS "customer ID", customer_name AS "customer name", city FROM Customers
WHERE city IN ('Chennai','Coimbatore') AND customer_name LIKE "%a";