DROP TABLE IF EXISTS sales;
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
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    employee_id INT,
    amount DECIMAL(10,2)
);
INSERT INTO employees (employee_id, employee_name, department_id) 
VALUES
(901, 'Arun', 1),
(902, 'Priya', 1),
(903, 'Ravi', 2),
(904, 'Meena', 2),
(905, 'Karthik', 3);
INSERT INTO departments (department_id, department_name)
VALUES
(1, 'IT'),
(2, 'Sales'),
(3, 'Finance');
INSERT INTO sales (sale_id, employee_id, amount)
VALUES
(9001, 901, 30000.00),
(9002, 902, 28000.00),
(9003, 903, 20000.00),
(9004, 904, 25000.00),
(9005, 905, 60000.00);
SELECT d.department_name, CAST(SUM(s.amount) AS DECIMAL(10,2)) AS total_sales FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN sales s
ON e.employee_id = s.employee_id
GROUP BY d.department_id, d.department_name
HAVING SUM(s.amount) > 50000;