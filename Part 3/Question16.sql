CREATE TABLE Employee(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    status VARCHAR(20) NOT NULL DEFAULT 'Activate'
);
INSERT INTO Employee(employee_id,employee_name,department,status)
VALUES
(101,'Arun','IT'),
(102,'Priya','HR'),
(103,'KArthik','Finance'),
(104,'Meena','IT'),
(105,'Rahul','Sales');