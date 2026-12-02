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
INSERT INTO employees(employee_id, employee_name, department_id) 
VALUES
(701, 'Anitha', 1),
(702, 'Bala', 2),
(703, 'Deepak', 1),
(704, 'Kavya', 3);
INSERT INTO departments(department_id, department_name) 
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales');
SELECT e.employee_name, d.department_name FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;