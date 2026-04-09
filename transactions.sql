/*
sequence of queries
it is combination of multipul queries
if one quari is not matched it will stop the entire queries
it is consistant
one operation it wil not efect other operation
once it is done it cannot be undone
rollback it will undo until the start transaction
*/
-- Step 1: Create Database
CREATE DATABASE IF NOT EXISTS BankDB;
USE BankDB;

-- Step 2: Create Table
CREATE TABLE Accounts (
    Acc_No INT PRIMARY KEY,
    Name VARCHAR(50),
    Balance DECIMAL(10,2)
);

-- Step 3: Insert Sample Data
INSERT INTO Accounts VALUES
(101, 'Arjun', 15000.00),
(102, 'Priya', 10000.00);

select * from accounts;

select @@autocommit;
set autocommit = 0;

start transaction;

update accounts
set balance = balance - 5000
where acc_no = 101;

update accounts
set balance = balance + 5000
where acc_no = 102;

select * from accounts;
commit; 
select * from accounts;

start transaction;

update accounts
set balance = balance - 2000
where acc_no = 101;

select * from accounts;

rollback;

start transaction;
-- step 1: deduct 1000
update accounts
set balance = balance - 1000
where acc_no = 101;

select*from accounts;

-- create savepoint
savepoint after_deduction;

-- step 2: Add 1000
update accounts
set balance = balance + 1000
where acc_no = 102;

select * from accounts;
-- suppose somthing goes wrong
-- rollback only to savepoint
rollback to after_deduction;

-- final commit
commit;

-- final data 
select * from accounts;