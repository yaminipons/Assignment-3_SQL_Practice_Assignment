DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
INSERT INTO employees (employee_id, employee_name, department_id) 
VALUES
(101, 'Arun', 1),
(102, 'Priya', 2),
(103, 'Karthik', 1),
(104, 'Meena', 3),
(105, 'Ravi', 2);
INSERT INTO departments (department_id, department_name) 
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales');
SELECT e.employee_name, d.department_name FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;