CREATE TABLE Customers(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);
CREATE TABLE Orders(
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL FOREIGN KEY REFERENCES Customers(customer_id),
    order_amount DECIMAL(10,2) NOT NULL CHECK(order_amount >= 0),
    order_status VARCHAR(20) NOT NULL DEFAULT 'Pending'
);