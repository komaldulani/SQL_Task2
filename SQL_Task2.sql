CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    account_type VARCHAR(20),
    balance DECIMAL(10,2),
    created_date DATE
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(10,2),
    transaction_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

INSERT INTO Accounts VALUES
(1, 'Amit Sharma', 'Nagpur', 'Savings', 50000, '2023-01-01'),
(2, 'Neha Verma', 'Mumbai', 'Current', 120000, '2023-01-10'),
(3, 'Rahul Singh', 'Pune', 'Savings', 75000, '2023-01-15'),
(4, 'Sneha Patil', 'Nagpur', 'Savings', 30000, '2023-02-01'),
(5, 'Karan Mehta', 'Delhi', 'Current', 200000, '2023-02-10'),

(6, 'Pooja Nair', 'Chennai', 'Savings', 45000, '2023-02-20'),
(7, 'Arjun Reddy', 'Hyderabad', 'Current', 150000, '2023-03-01'),
(8, 'Ritika Shah', 'Ahmedabad', 'Savings', 60000, '2023-03-05'),
(9, 'Vikas Yadav', 'Lucknow', 'Savings', 35000, '2023-03-10'),
(10, 'Meera Das', 'Kolkata', 'Current', 90000, '2023-03-15'),

(11, 'Sahil Khan', 'Bhopal', 'Savings', 40000, '2023-03-20'),
(12, 'Ankit Jain', 'Indore', 'Current', 110000, '2023-03-25'),
(13, 'Divya Reddy', 'Hyderabad', 'Savings', 55000, '2023-04-01'),
(14, 'Rahul Verma', 'Delhi', 'Current', 130000, '2023-04-05'),
(15, 'Priya Kulkarni', 'Pune', 'Savings', 70000, '2023-04-10'),

(16, 'Rohit Sharma', 'Mumbai', 'Savings', 80000, '2023-04-15'),
(17, 'Ananya Gupta', 'Delhi', 'Savings', 65000, '2023-04-20'),
(18, 'Kunal Singh', 'Lucknow', 'Current', 140000, '2023-04-25'),
(19, 'Simran Kaur', 'Chandigarh', 'Savings', 50000, '2023-05-01'),
(20, 'Aditya Rao', 'Hyderabad', 'Current', 160000, '2023-05-05'),

(21, 'Nisha Patel', 'Ahmedabad', 'Savings', 72000, '2023-05-10'),
(22, 'Varun Mehta', 'Jaipur', 'Current', 125000, '2023-05-15'),
(23, 'Tina Das', 'Kolkata', 'Savings', 48000, '2023-05-20'),
(24, 'Sandeep Yadav', 'Bhopal', 'Savings', 39000, '2023-05-25'),
(25, 'Pallavi Iyer', 'Chennai', 'Current', 115000, '2023-06-01'),

(26, 'Deepak Jain', 'Indore', 'Savings', 53000, '2023-06-05'),
(27, 'Rakesh Verma', 'Delhi', 'Current', 175000, '2023-06-10'),
(28, 'Shreya Kulkarni', 'Pune', 'Savings', 62000, '2023-06-15'),
(29, 'Mohit Agarwal', 'Surat', 'Current', 98000, '2023-06-20'),
(30, 'Isha Nair', 'Kochi', 'Savings', 57000, '2023-06-25');

INSERT INTO Transactions VALUES
(1, 1, 'Deposit', 10000, '2023-06-01', 'Success'),
(2, 2, 'Withdrawal', 20000, '2023-06-02', 'Success'),
(3, 3, 'Deposit', 15000, '2023-06-03', 'Success'),
(4, 4, 'Withdrawal', 5000, '2023-06-04', 'Failed'),
(5, 5, 'Deposit', 25000, '2023-06-05', 'Success'),

(6, 6, 'Withdrawal', 7000, '2023-06-06', 'Success'),
(7, 7, 'Deposit', 30000, '2023-06-07', 'Success'),
(8, 8, 'Withdrawal', 8000, '2023-06-08', 'Success'),
(9, 9, 'Deposit', 12000, '2023-06-09', 'Failed'),
(10, 10, 'Withdrawal', 10000, '2023-06-10', 'Success'),

(11, 11, 'Deposit', 9000, '2023-06-11', 'Success'),
(12, 12, 'Withdrawal', 15000, '2023-06-12', 'Success'),
(13, 13, 'Deposit', 11000, '2023-06-13', 'Success'),
(14, 14, 'Withdrawal', 20000, '2023-06-14', 'Failed'),
(15, 15, 'Deposit', 18000, '2023-06-15', 'Success'),

(16, 16, 'Withdrawal', 6000, '2023-06-16', 'Success'),
(17, 17, 'Deposit', 22000, '2023-06-17', 'Success'),
(18, 18, 'Withdrawal', 25000, '2023-06-18', 'Success'),
(19, 19, 'Deposit', 14000, '2023-06-19', 'Success'),
(20, 20, 'Withdrawal', 30000, '2023-06-20', 'Failed'),

(21, 21, 'Deposit', 17000, '2023-06-21', 'Success'),
(22, 22, 'Withdrawal', 21000, '2023-06-22', 'Success'),
(23, 23, 'Deposit', 8000, '2023-06-23', 'Success'),
(24, 24, 'Withdrawal', 9000, '2023-06-24', 'Success'),
(25, 25, 'Deposit', 20000, '2023-06-25', 'Success'),

(26, 26, 'Withdrawal', 7000, '2023-06-26', 'Failed'),
(27, 27, 'Deposit', 26000, '2023-06-27', 'Success'),
(28, 28, 'Withdrawal', 11000, '2023-06-28', 'Success'),
(29, 29, 'Deposit', 15000, '2023-06-29', 'Success'),
(30, 30, 'Withdrawal', 5000, '2023-06-30', 'Success');

SELECT * FROM Accounts WHERE balance > 100000;

SELECT * FROM Accounts WHERE balance > 50000;

select * from accounts where balance between 3000 and 8000;

SELECT * FROM Accounts WHERE balance NOT BETWEEN 30000 AND 80000;

SELECT * FROM Accounts WHERE city = 'Nagpur';

select * from accounts where city in ('Nagpur', 'Mumbai');

SELECT * FROM Accounts WHERE city = 'Mumbai';

SELECT * FROM Accounts WHERE city <> 'Delhi';

SELECT * FROM Accounts WHERE city IN ('Pune','Delhi');

SELECT * FROM Accounts WHERE city NOT IN ('Nagpur','Mumbai');

SELECT * FROM Accounts WHERE account_type = 'Savings';

SELECT * FROM Accounts WHERE account_type = 'Current';

SELECT * FROM Accounts WHERE account_type <> 'Savings';

select * from accounts where created_date > '2023-03-01';

SELECT * FROM Accounts WHERE created_date < '2023-02-01';

SELECT * FROM Accounts WHERE created_date = '2023-01-10';

SELECT * FROM Accounts WHERE customer_name LIKE 'A%';

SELECT * FROM Accounts WHERE customer_name LIKE '%a';

SELECT * FROM Accounts WHERE customer_name LIKE '%Sharma%';


-- Balance conditions
SELECT * FROM Accounts WHERE balance >= 70000;
SELECT * FROM Accounts WHERE balance <= 60000;
SELECT * FROM Accounts WHERE balance BETWEEN 40000 AND 100000;

-- City + balance
SELECT * FROM Accounts WHERE city = 'Delhi' AND balance > 100000;
SELECT * FROM Accounts WHERE city = 'Pune' AND balance < 80000;
SELECT * FROM Accounts WHERE city = 'Mumbai' OR balance > 150000;

-- Account type + balance
SELECT * FROM Accounts WHERE account_type = 'Savings' AND balance > 60000;
SELECT * FROM Accounts WHERE account_type = 'Current' AND balance < 150000;

-- Date filters
SELECT * FROM Accounts WHERE created_date BETWEEN '2023-03-01' AND '2023-06-01';
SELECT * FROM Accounts WHERE created_date >= '2023-04-01';

-- NULL checks (future-proof)
SELECT * FROM Accounts WHERE city IS NOT NULL;

-- Pattern matching
SELECT * FROM Accounts WHERE customer_name LIKE '%Verma%';
SELECT * FROM Accounts WHERE customer_name LIKE '_a%';

-- Transactions table
SELECT * FROM Transactions WHERE amount > 20000;
SELECT * FROM Transactions WHERE amount < 10000;
SELECT * FROM Transactions WHERE status = 'Failed';
SELECT * FROM Transactions WHERE transaction_type = 'Deposit';
SELECT * FROM Transactions WHERE transaction_type = 'Withdrawal';

-- Combined conditions
SELECT * FROM Transactions WHERE amount > 10000 AND status = 'Success';
SELECT * FROM Transactions WHERE amount < 15000 OR status = 'Failed';

-- Date filtering
SELECT * FROM Transactions WHERE transaction_date BETWEEN '2023-06-10' AND '2023-06-20';

-- IN conditions
SELECT * FROM Transactions WHERE account_id IN (1,5,10,15);
SELECT * FROM Transactions WHERE account_id NOT IN (2,4,6);

update accounts set balance = balance + 5000 where city = 'Nagpur';

update accounts set balance = balance * 1.05 where balance < 5000;

update accounts set city = 'pune' where city = 'Nagpur';

UPDATE Accounts SET account_type = 'Savings' WHERE balance < 30000;

update accounts set balance = 6000 where account_id = 1

-- Balance updates
UPDATE Accounts SET balance = balance + 10000 WHERE balance < 60000;
UPDATE Accounts SET balance = balance - 5000 WHERE balance > 100000;

-- City updates
UPDATE Accounts SET city = 'Mumbai' WHERE city = 'Pune';
UPDATE Accounts SET city = 'Delhi' WHERE city = 'Jaipur';

-- Account type updates
UPDATE Accounts SET account_type = 'Current' WHERE balance > 150000;

-- Date updates
UPDATE Accounts SET created_date = '2023-07-01' WHERE created_date < '2023-02-01';

-- Transactions updates
UPDATE Transactions SET status = 'Success' WHERE status = 'Failed';
UPDATE Transactions SET amount = amount + 2000 WHERE transaction_type = 'Deposit';
UPDATE Transactions SET amount = amount - 1000 WHERE transaction_type = 'Withdrawal';

-- Conditional updates
UPDATE Transactions SET status = 'Review' WHERE amount > 25000;
UPDATE Transactions SET status = 'Cancelled' WHERE transaction_date < '2023-06-10';

-- Specific rows
UPDATE Accounts SET balance = 90000 WHERE account_id = 10;
UPDATE Transactions SET amount = 5000 WHERE transaction_id = 5;


-- Increase balance for specific cities
UPDATE Accounts SET balance = balance + 2000 WHERE city = 'Mumbai';
UPDATE Accounts SET balance = balance + 3000 WHERE city = 'Delhi';

-- Decrease balance for high-value accounts
UPDATE Accounts SET balance = balance - 10000 WHERE balance > 150000;

-- Normalize city names
UPDATE Accounts SET city = 'Pune' WHERE city = 'pune';

-- Update based on account type
UPDATE Accounts SET balance = balance + 5000 WHERE account_type = 'Savings';
UPDATE Accounts SET balance = balance + 7000 WHERE account_type = 'Current';

-- Mixed conditions
UPDATE Accounts SET balance = balance * 1.10 WHERE city = 'Hyderabad' AND account_type = 'Current';
UPDATE Accounts SET balance = balance * 0.95 WHERE city = 'Nagpur' AND account_type = 'Savings';

-- Update using date condition
UPDATE Accounts SET balance = balance + 1000 WHERE created_date > '2023-04-01';
UPDATE Accounts SET balance = balance - 2000 WHERE created_date < '2023-02-01';

-- Update customer names (example cleanup)
UPDATE Accounts SET customer_name = 'Rahul S.' WHERE customer_name = 'Rahul Singh';

-- Set minimum balance rule
UPDATE Accounts SET balance = 30000 WHERE balance < 30000;

-- Transactions table updates

-- Fix failed transactions
UPDATE Transactions SET status = 'Success' WHERE status = 'Failed' AND amount < 10000;

-- Add charges for withdrawals
UPDATE Transactions SET amount = amount + 100 WHERE transaction_type = 'Withdrawal';

-- Bonus for deposits
UPDATE Transactions SET amount = amount + 500 WHERE transaction_type = 'Deposit';

-- High value transaction flag
UPDATE Transactions SET status = 'High Value' WHERE amount > 25000;

-- Old transaction update
UPDATE Transactions SET status = 'Archived' WHERE transaction_date < '2023-06-05';

-- Specific account transactions
UPDATE Transactions SET status = 'Priority' WHERE account_id IN (1,2,3);

-- Combination conditions
UPDATE Transactions SET amount = amount * 1.02 WHERE status = 'Success' AND transaction_type = 'Deposit';

-- Penalize failed withdrawals
UPDATE Transactions SET amount = amount - 500 WHERE status = 'Failed' AND transaction_type = 'Withdrawal';

-- Set all June end transactions as reviewed
UPDATE Transactions SET status = 'Reviewed' WHERE transaction_date >= '2023-06-25';

-- Update single rows
UPDATE Accounts SET balance = 100000 WHERE account_id = 5;
UPDATE Transactions SET status = 'Corrected' WHERE transaction_id = 9;

select * from accounts
select * from transactions