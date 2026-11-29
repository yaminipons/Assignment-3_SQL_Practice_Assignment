CREATE TABLE BankAccountManagement(
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(12,2) NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Activate'
);
INSERT INTO BankAccountManagement(account_id, customer_name,account_number,balance)
VALUES
(401,'Suresh Kumar','ACC10001',25000.00),
(402,'Anitha Devi','ACC10002',45000.00),
(403,'Mohan Raj','ACC10003',18000.00);