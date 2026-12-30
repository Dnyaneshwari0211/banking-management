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


USE BankingDB;

SELECT * FROM Customers;

SELECT FirstName, LastName, Email, Phone
FROM Customers;

SELECT AccountID, AccountType, Balance
FROM Accounts;

SELECT * FROM Accounts
WHERE AccountType = 'Savings';

SELECT * FROM Accounts
WHERE Balance > 25000;

SELECT * FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

SELECT * FROM Customers
WHERE CustomerID IN (101, 102, 103);

SELECT * FROM Customers
WHERE FirstName LIKE 'R%';

SELECT * FROM Accounts;

SELECT * FROM Accounts
WHERE Balance < 15000;

SELECT * FROM Transactions
WHERE Amount BETWEEN 1000 AND 10000;

SELECT * FROM Customers
WHERE CustomerID IN (104, 105);

SELECT * FROM Customers
WHERE LastName LIKE 'S%';

SELECT * FROM Customers
ORDER BY FirstName ASC;

SELECT * FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT * FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT * FROM Transactions
LIMIT 5 OFFSET 2;

SELECT * FROM Customers
ORDER BY LastName ASC;

SELECT * FROM Transactions
ORDER BY Amount desc
LIMIT 5;

SELECT DISTINCT TransactionType
FROM Transactions;

SELECT * FROM Transactions
LIMIT 4 OFFSET 3;

SELECT * FROM Customers
WHERE Phone IS NULL;

SELECT * FROM Customers
WHERE Email IS NOT NULL;

SELECT * FROM Customers
WHERE Email IS NULL;

SELECT * FROM Accounts
WHERE Balance IS NOT NULL;


        
   select TransactionID,
    Amount,
    CASE
        WHEN Amount >= 50000 THEN 'High Transaction'
        WHEN Amount >= 25000 THEN 'Medium Transaction'
        ELSE 'Low Transaction'
    END AS TransactionCategory
FROM Transactions;

SELECT
    AccountID,
    Balance,
    RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT
    TransactionID,
    Amount,
    SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

-- Generate running total for account balances
SELECT AccountID, Balance,
          sum(Balance) OVER (ORDER BY AccountID) AS RunningTotal
from Accounts;

-- Display maximum transaction amount using a window function


select * from customers
where FirstName like "A%";

select * from customers
where Email like "%gmail%";

select * from customers
where LastName like "%kar";

select * from customers
where FirstName like "R%";

select * from customers
where Email like "%yahoo%";

select * from customers
where LastName like "P%";

select * from customers
where Phone like "%qq";

select * from Accounts
where AccountType in ("Savings","Current");

select * from Transactions
where TransactionType in ("Deposit","Withdrawl");

select * from customers
where CustomerID in (101,102,105);

select * from Accounts
where AccountType in ("Salary","Savings");


select * from transactions 
where TransactionType in ("Deposit","Payment");

select * from customers
where CustomerID in (103,104);

select * from Accounts
where AccountID in (201,202);

SELECT *
FROM Customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

select *
from Customers
order by FirstName;

select *
from Accounts
order by AccountType;

select *
from transactions
order by amount desc;

select * 
from customers
order by DateOfBirth;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

select *
from Transactions
order by Amount desc
LIMIT 3;

select *
from customers
limit 4;

select *
from Accounts
limit 3 offset 2;

select * from transactions;

select * from Transactions
order by TransactionDate desc
limit 5;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;


select * from customers;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT
CONCAT(FirstName,' - ',LastName) AS FullName
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;

SELECT CEIL(1256.25) AS Ceiling_Value;

SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select * from customers;

SELECT CURDATE(); 

SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;


select LoanID,CustomerID,LoanAmount,
Rank() over (order by LoanAmount desc) as LoanRank
from Loans;

select LoanID,CustomerID, LoanAmount,
Dense_rank() over (order by LoanAmount desc) as DenseRank
from Loans;

select LoanID,CustomerID, LoanAmount,
Row_number() over (order by LoanAmount desc) as RowNumber 
from Loans;

select LoanID, CustomerID, LoanAmount,
Row_number() over (partition by CustomerID order by LoanAmount desc ) as Rownum
from Loans;

select LoanID, CustomerID, LoanAmount,
SUM(LoanAmount) over (order by LoanAmount desc) as RunningTotal
from Loans;

select LoanID, CustomerID, LoanAmount,
LAG(LoanAmount) over (order by LoanAmount desc) as PreviousLoanAmount
from Loans;

select LoanID, CustomerID, LoanAmount,
LEAD(LoanAmount) over (order by LoanAmount desc) as NextLoanAmount
from Loans;

select
a.AccountID , a.AccountType, a.Balance, t.TransactionID, t.TransactionDate, t.TransactionType, t,Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT
    a.AccountID, a.AccountType, a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID;

SELECT
a.AccountID, a.AccountType, a.Balance,
t.TransactionID,
t.TransactionDate,
t.TransactionType,
t.Amount
FROM Accounts a LEFT JOIN Transactions t ON a.AccountID = t.AccountID;


select* from transactions;

select
a.AccountID, a.AccountType, a.Balance,
t.TransactionID,
t.TransactionDate,
t.TransactionType,
t.Amount
FROM Accounts a LEFT JOIN Transactions t ON a.AccountID = t.AccountID
where t.TransactionType = 'Deposit';

SELECT
a.AccountID, a.AccountType, a.Balance,
t.TransactionID,
t.TransactionDate,
t.TransactionType,
t.Amount
FROM Accounts a LEFT JOIN Transactions t ON a.AccountID = t.AccountID
WHERE a.Balance > 30000
ORDER BY a.Balance DESC;


CREATE DATABASE joins_db;

USE joins_db;

CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50),
location VARCHAR(50)
);

INSERT INTO departments VALUES
(101, 'IT', 'Pune'),
(102, 'HR', 'Mumbai'),
(103, 'Sales', 'Delhi'),
(104, 'Finance', 'Pune'),
(105, 'Marketing', 'Bangalore'),
(106, 'Operations', 'Hyderabad'),
(107, 'Research', 'Mumbai');


CREATE TABLE employees (
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
dept_id INT,
salary INT,
joining_date DATE,
manager_id INT
);

INSERT INTO employees VALUES
(1, 'Suraj', 101, 90000, '2020-01-15', NULL),
(2, 'Rahul', 101, 60000, '2022-01-15', 1),
(3, 'Amit', 101, 70000, '2021-03-10', 1),
(4, 'Neha', 102, 50000, '2023-06-12', 5),
(5, 'Priya', 102, 75000, '2020-08-20', NULL),
(6, 'Kunal', 103, 55000, '2022-04-18', 7),
(7, 'Sneha', 103, 80000, '2021-09-25', NULL),
(8, 'Rohan', 101, 70000, '2023-02-14', 1),
(9, 'Pooja', 102, 50000, '2022-07-11', 5),
(10, 'Akash', 103, 45000, '2024-01-10', 7),
(11, 'Vishal', 104, 85000, '2021-11-15', NULL),
(12, 'Anjali', 104, 65000, '2022-12-05', 11),
(13, 'Omkar', 104, 75000, '2023-03-18', 11),
(14, 'Sakshi', 105, 55000, '2023-08-21', 15),
(15, 'Aditya', 105, 80000, '2020-02-12', NULL),
(16, 'Nikita', 101, 60000, '2022-10-09', 1),
(17, 'Pratik', 104, 50000, '2024-04-15', 11),
(18, 'Shreya', 105, 70000, '2021-06-19', 15),
(19, 'Yash', NULL, 45000, '2023-09-23', NULL),
(20, 'Rutuja', NULL, 80000, '2020-12-17', NULL);


SELECT * FROM employees;

SELECT * FROM departments;


select upper(e.emp_name) as emp_name, lower(d.dept_id) as dept_id from employees e
left join departments departments
on e.dept_id = d.dept_id
where e.emp_id is null

union all

select upper(e.emp_name) as emp_name, lower(d.dept_id) as dept_id from employees e
right join departments departments
on e.dept_id = d.dept_id
where e.emp_id is null;


create database if not exists subquery_db;

use subquery_db;

create table departments (
dept_id int primary key,
dept_name varchar(50),
location varchar(50)
);

insert into departments values
(101, 'it', 'pune'),
(102, 'hr', 'mumbai'),
(103, 'sales', 'pune'),
(104, 'finance', 'delhi'),
(105, 'marketing', 'mumbai');


create table employees (
emp_id int primary key,
emp_name varchar(50),
salary int,
dept_id int,
foreign key (dept_id) references departments(dept_id)
);

insert into employees values
(1, 'rahul', 60000, 101),
(2, 'amit', 80000, 101),
(3, 'neha', 50000, 102),
(4, 'priya', 70000, 102),
(5, 'kunal', 40000, 103),
(6, 'sneha', 60000, 103),
(7, 'rohan', 90000, 104),
(8, 'pooja', 30000, 104),
(9, 'akash', 50000, 101),
(10, 'riya', 70000, 103);


select * from employees;

select * from department;

select *from employee e where 

select
 AVG(Amount)
FROM Transactions;

SELECT AVG(Amount)
FROM Transactions;
  
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance >
(
    SELECT AVG(Balance)
    FROM Accounts
)
ORDER BY Balance DESC;  


SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE AccountID IN
(
    SELECT AccountID
    FROM Transactions
    WHERE TransactionType = 'Deposit'
);
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance =
(
    SELECT MAX(Balance)
    FROM Accounts
);


create view depart_employee as select emp_id,emp_name from employees where salary>1000;
select *from depart_employee;
create  or replace view depart_employee as select emp_id, salary,emp_name from employees where salary>1000;
select * from depart_employee;


CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 30000;


CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT
    a.AccountID, a.AccountType, a.Balance, a.CustomerID,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
ON a.AccountID = t.AccountID
WHERE a.Balance > 30000;

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID,
    TransactionID,
    TransactionDate,
    TransactionType,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;
 
 
