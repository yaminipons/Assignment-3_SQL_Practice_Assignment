CREATE TABLE Customers(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    membership VARCHAR(100) NOT NULL
);
INSERT INTO Customers(customer_id,customer_name,city,membership)
VALUES
(401,'Arun Kumar','Chennai','Gold'),
(402,'Priya','Coimbatore','Silver'),
(403,'Anitha','Madurai','Gold'),
(404,'Ravi','Salem','Bronze'),
(405,'Ajay','Chennai','Silver');