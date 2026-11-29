CREATE TABLE Employee(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);
INSERT INTO Employee(employee_id,employee_name,department,salary)
VALUES
(201,'Anitha','IT',55000),
(202,'Bala','HR',45000),
(203,'Deepak','Finance',60000),
(204,'Kavya','Sales',48000),
(205,'Naveen','IT',52000);