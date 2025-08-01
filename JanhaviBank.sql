CREATE DATABASE JanhaviBank;
USE JanhaviBank ;
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address TEXT,
    dob DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    account_number VARCHAR(20) UNIQUE,
    account_type ENUM('Savings', 'Current'),
    balance DECIMAL(15,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    type ENUM('Deposit', 'Withdrawal', 'Transfer'),
    amount DECIMAL(15,2),
    description VARCHAR(255),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    related_account_id INT DEFAULT NULL, -- for transfers
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    loan_type VARCHAR(50),
    amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    duration_months INT,
    status ENUM('Pending', 'Approved', 'Rejected', 'Closed') DEFAULT 'Pending',
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
CREATE TABLE LoanPayments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount_paid DECIMAL(15,2),
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);
-- Insert transaction
INSERT INTO Transactions (account_id, type, amount, description)
VALUES (101, 'Deposit', 5000, 'Initial deposit');

-- Update account balance
UPDATE Accounts
SET balance = balance + 5000
WHERE account_id = 101;
-- Check balance before withdrawing (recommended in application layer)

-- Insert transaction
INSERT INTO Transactions (account_id, type, amount, description)
VALUES (101, 'Withdrawal', 2000, 'ATM Withdrawal');

-- Update balance
UPDATE Accounts
SET balance = balance - 2000
WHERE account_id = 101;
-- Insert transaction for sender
INSERT INTO Transactions (account_id, type, amount, description, related_account_id)
VALUES (101, 'Transfer', 1000, 'Transfer to Account 102', 102);

-- Insert transaction for receiver
INSERT INTO Transactions (account_id, type, amount, description, related_account_id)
VALUES (102, 'Deposit', 1000, 'Received from Account 101', 101);

-- Update balances
UPDATE Accounts SET balance = balance - 1000 WHERE account_id = 101;
UPDATE Accounts SET balance = balance + 1000 WHERE account_id = 102;
CREATE TABLE Deposits (
    deposit_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(15,2),
    method ENUM('Cash', 'Cheque', 'UPI', 'NetBanking') DEFAULT 'Cash',
    deposit_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(255),
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);
CREATE TABLE Withdrawals (
    withdrawal_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(15,2),
    method ENUM('Cash', 'ATM', 'UPI', 'Cheque') DEFAULT 'Cash',
    withdrawal_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(255),
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);
SHOW TABLES;


