CREATE TABLE BankAccountManagement(
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(12,2) NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Activate'
);