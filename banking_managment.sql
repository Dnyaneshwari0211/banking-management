SHOW DATABASES;

create database Bankings_DB;

use Bankings_DB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

desc Customers;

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

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

ALTER TABLE Accounts
ADD BranchID INT;

ALTER TABLE Branches
ADD PRIMARY KEY (BranchID);

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

ALTER TABLE Transactions
ADD AccountID INT;

ALTER TABLE Accounts
ADD PRIMARY KEY (AccountID);

ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

ALTER TABLE Loans
ADD CustomerID INT;

ALTER TABLE Loans
ADD CONSTRAINT FK_Loans_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);


INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth, AccountCreationDate)
VALUES
(102,'Priya','Patil','priya@gmail.com','9876543211','1999-06-20','2024-01-10'),
(103,'Amit','Deshmukh','amit@gmail.com','9876543212','1997-08-12','2024-02-15'),
(104,'Sneha','Joshi','sneha@gmail.com','9876543213','2000-11-25','2024-03-20'),
(105,'Rohan','Kulkarni','rohan@gmail.com','9876543214','1998-09-10','2024-04-05');

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(1,'Pune Main Branch','FC Road, Pune','0201234567'),
(2,'Mumbai Branch','Andheri, Mumbai','0221234567'),
(3,'Nashik Branch','College Road, Nashik','0253123456'),
(4,'Nagpur Branch','Sitabuldi, Nagpur','0712123456'),
(5,'Delhi Branch','Connaught Place, Delhi','0111234567');

INSERT INTO Accounts
(AccountID, CustomerID, BranchID, AccountType, Balance)
VALUES
(202,102,2,'Current',35000),
(203,103,3,'Savings',45000),
(204,104,4,'Savings',55000),
(205,105,5,'Current',65000);

INSERT INTO Transactions
(TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
(301,201,'2024-04-01',5000,'Deposit'),
(302,202,'2024-04-02',2000,'Withdrawal'),
(303,203,'2024-04-03',7000,'Deposit'),
(304,204,'2024-04-04',3000,'Withdrawal'),
(305,205,'2024-04-05',1500,'Deposit');

INSERT INTO Loans
(LoanID, CustomerID, LoanAmount, InterestRate, StartDate, EndDate)
VALUES
(401,101,200000,8.50,'2024-01-01','2029-01-01'),
(402,102,150000,9.00,'2024-02-01','2028-02-01'),
(403,103,300000,8.75,'2024-03-01','2030-03-01'),
(404,104,250000,9.25,'2024-04-01','2029-04-01'),
(405,105,100000,8.00,'2024-05-01','2027-05-01');

SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE Accounts
SET BALANCE=30000
WHERE AccountID=201;

SELECT * FROM Accounts;
SELECT * FROM Customers;

DELETE FROM Transactions
WHERE TransactionID = 302;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Accounts;

SELECT * FROM Transactions;



