CREATE DATABASE hdfcbank;
USE hdfcbank;
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(50) NOT NULL UNIQUE,
    user_password VARCHAR(50) NOT NULL,
    user_role ENUM('admin','customer') NOT NULL
);
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    account_type ENUM('savings','current') NOT NULL,
    account_balance DECIMAL(10,2) DEFAULT 15000,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE requests (
    req_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    req_type VARCHAR(30) NOT NULL,
    req_amount DECIMAL(10,2),
    req_status VARCHAR(20) DEFAULT 'pending',
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
SHOW TABLES;
DESC users;
DESC accounts;
DESC requests;
SELECT * FROM users;
SELECT * FROM accounts;
SELECT * FROM requests;








