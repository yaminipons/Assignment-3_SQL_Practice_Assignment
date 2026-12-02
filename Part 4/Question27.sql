DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(10,2)
);
INSERT INTO employees(employee_id, employee_name, department, designation, salary) 
VALUES
(2001, 'Ravi Kumar', 'Support', 'Executive', 38000.00),
(2002, 'Anitha Raj', 'IT', 'Developer', 52000.00),
(2003, 'Suresh Babu', 'Support', 'Executive', 41000.00),
(2004, 'Priya Sharma', 'HR', 'Executive', 40000.00),
(2005, 'Kavin Raj', 'Support', 'Senior Executive', 48000.00),
(2006, 'Divya Devi', 'Finance', 'Analyst', 45000.00);
UPDATE employees
SET department = 'Customer Success'
WHERE department = 'Support';
SELECT * FROM employees;