CREATE TABLE Departments(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);
CREATE TABLE Employees(
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    department_id INT NOT NULL FOREIGN KEY REFERENCES Departments(department_id),
    salary DECIMAL(10,2) NOT NULL CHECK(salary>=0),
    employee_status VARCHAR(20) DEFAULT 'Active'
);