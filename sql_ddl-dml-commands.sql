create database bankingdb;

use bankingdb;
CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);
CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);
CREATE TABLE Customers (
    customerId INT,
    firstName varchar(20),
    lastName varchar(20),
    email  varchar(60),
    phone bigint
);
select * from customers;

alter table customers add column DOB date;


alter table accounts add column MinBalance bigint;

alter table customers MODIFY email varchar(40);

ALTER TABLE Accounts
ADD CONSTRAINT MinBalance
CHECK (Balance >= 1000);

-- ALTER TABLE customers
-- ADD CONSTRAINT customerId primary key;

-- 10:15:24	ALTER TABLE customers ADD CONSTRAINT customerId primary key	Error Code: 1064. You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '' at line 2	0.000 sec

alter table customers add primary key (customerId);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT CustomerID
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DOB)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);
SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;


delete from customers where customerId=101;

select * from accounts;
delete from accounts where accountid=201;
-- 10:36:51	delete from customers where customerId=101	Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`bankingdb`.`accounts`, CONSTRAINT `CustomerID` FOREIGN KEY (`CustomerID`) REFERENCES `customers` (`customerId`))	0.031 sec

select * from customers


select * from accounts;

select balance,AccountType from accounts

select * from customers where customerId=101