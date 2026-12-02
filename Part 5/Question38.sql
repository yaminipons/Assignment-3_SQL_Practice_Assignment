DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50)
);
INSERT INTO employees(employee_id, employee_name, department) 
VALUES
(301, 'Suresh', 'IT'),
(302, 'Divya', 'IT'),
(303, 'Ganesh', 'HR'),
(304, 'Kavya', 'Finance'),
(305, 'Manoj', 'IT');
SELECT department, COUNT(*) AS employee_count FROM employees
GROUP BY department;