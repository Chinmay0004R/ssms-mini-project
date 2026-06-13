create database CM_bank;
use CM_bank;

create table customers_table(
customerID int primary key ,
customerName varchar(50) not null,
PhoneNO varchar(15),
city varchar(50),
accountType varchar(20)
);


create table Accounts_table(
accountID int primary key,
customerID int,
balance int,
openDate date,
foreign key(customerID) references customers_table(customerID)
);


create table transactions_table(
transactionID int primary key,
accountID int,
transactionType varchar(25),
amount int,
transactionDate date,
foreign key(accountID) references Accounts_table(accountID)
);


create table loans_table(
loanID int primary key,
customerID int,
loanAmount int,
loanType varchar(50),
foreign key(customerID) references customers_table(customerID)
);



INSERT INTO customers_table
VALUES
(1,'Rahul Sharma','9876543210','Pune','Savings'),
(2,'Sneha Patil','9988776655','Mumbai','Current'),
(3,'Aman Verma','9123456780','Nagpur','Savings'),
(4,'Priya Singh','9012345678','Delhi','Current'),
(5,'Karan Mehta','9871203456','Hyderabad','Savings'),
(6,'Neha Joshi','9988001122','Pune','Current'),
(7,'Rohit Kumar','9765432109','Bangalore','Savings'),
(8,'Pooja Sharma','9876540001','Chennai','Savings'),
(9,'Vivek Shah','9001122334','Ahmedabad','Current'),
(10,'Anjali Verma','9988771100','Jaipur','Savings');

select * from customers_table;

INSERT INTO Accounts_table
VALUES
(1001,1,55000,'2025-01-10'),
(1002,2,120000,'2024-11-20'),
(1003,3,35000,'2025-03-15'),
(1004,4,98000,'2025-02-01'),
(1005,5,75000,'2025-01-25'),
(1006,6,150000,'2024-12-18'),
(1007,7,42000,'2025-04-10'),
(1008,8,88000,'2025-05-05'),
(1009,9,200000,'2024-09-30'),
(1010,10,67000,'2025-03-22');

select * from Accounts_table;



INSERT INTO transactions_table
VALUES
(1,1001,'Deposit',10000,'2026-06-01'),
(2,1001,'Withdraw',5000,'2026-06-02'),
(3,1002,'Deposit',25000,'2026-06-02'),
(4,1003,'Withdraw',3000,'2026-06-03'),
(5,1004,'Deposit',15000,'2026-06-04'),
(6,1005,'Deposit',12000,'2026-06-05'),
(7,1006,'Withdraw',7000,'2026-06-05'),
(8,1007,'Deposit',9000,'2026-06-06'),
(9,1008,'Withdraw',4500,'2026-06-06'),
(10,1009,'Deposit',30000,'2026-06-07'),
(11,1010,'Withdraw',2000,'2026-06-07'),
(12,1002,'Withdraw',10000,'2026-06-08'),
(13,1003,'Deposit',5000,'2026-06-08'),
(14,1005,'Withdraw',3500,'2026-06-09'),
(15,1007,'Deposit',15000,'2026-06-09');

select * from transactions_table;

INSERT INTO loans_table
VALUES
(1,1,500000,'Home Loan'),
(2,2,200000,'Car Loan'),
(3,4,100000,'Education Loan'),
(4,5,300000,'Business Loan'),
(5,6,150000,'Personal Loan'),
(6,8,250000,'Home Loan'),
(7,9,400000,'Business Loan'),
(8,10,180000,'Car Loan');

select * from loans_table
where customerID = 5;

--Display customer names, account numbers, and account balances using INNER JOIN
SELECT c.customerName,a.accountID,a.balance
FROM customers_table c
INNER JOIN Accounts_table a
ON c.customerID = a.customerID;



--Find the top 3 customers with the highest account balances
SELECT TOP 3
       c.customerName,
       a.balance
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID
ORDER BY a.balance DESC;



--Find the total deposited amount and total withdrawn amount separately
SELECT
SUM(CASE
        WHEN transactionType = 'Deposit'
        THEN amount
        ELSE 0
    END) AS Total_Deposit,

SUM(CASE
        WHEN transactionType = 'Withdraw'
        THEN amount
        ELSE 0
    END) AS Total_Withdraw
FROM transactions_table;



--Display customer-wise total transaction amount using GROUP BY
SELECT c.customerName,
       SUM(t.amount) AS Total_Transaction
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID
JOIN transactions_table t
ON a.accountID = t.accountID
GROUP BY c.customerName;


--Find customers whose balances are greater than the average bank balance
SELECT c.customerName,
       a.balance
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID
WHERE a.balance >
(
    SELECT AVG(balance)
    FROM Accounts_table
);



--Show the highest transaction amount performed by each customer
SELECT c.customerName,
       MAX(t.amount) AS Highest_Transaction
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID
JOIN transactions_table t
ON a.accountID = t.accountID
GROUP BY c.customerName;



--Display all customers who have not taken any loans using LEFT JOIN
SELECT c.customerID,
       c.customerName
FROM customers_table c
LEFT JOIN loans_table l
ON c.customerID = l.customerID
WHERE l.loanID IS NULL;



--Find the total number of transactions performed by each customer
SELECT c.customerName,
       COUNT(t.transactionID) AS Total_Transactions
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID
JOIN transactions_table t
ON a.accountID = t.accountID
GROUP BY c.customerName;



--Rank customers based on their account balances using RANK()
SELECT c.customerName,
       a.balance,
       RANK() OVER(ORDER BY a.balance DESC) AS Customer_Rank
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID;



--Display dense ranking of customers according to balance using DENSE_RANK()
SELECT c.customerName,
       a.balance,
       DENSE_RANK() OVER(ORDER BY a.balance DESC) AS Dense_Rank
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID;



--Show previous transaction amount using LAG()
SELECT transactionID,
       transactionDate,
       amount,
       LAG(amount) OVER(ORDER BY transactionDate) AS Previous_Amount
FROM transactions_table;




--Show next transaction amount using LEAD()
SELECT transactionID,
       transactionDate,
       amount,
       LEAD(amount) OVER(ORDER BY transactionDate) AS Next_Amount
FROM transactions_table;




--Calculate running total of transaction amounts using SUM() OVER()
SELECT transactionID,
       transactionDate,
       amount,
       SUM(amount) OVER(ORDER BY transactionDate) AS Running_Total
FROM transactions_table;




--Find the second highest account balance
SELECT MAX(balance) AS Second_Highest_Balance
FROM Accounts_table
WHERE balance <
(
    SELECT MAX(balance)
    FROM Accounts_table
);


/*

--Find the second highest account balance

WITH BalanceRank AS
(
    SELECT balance,
           DENSE_RANK() OVER(ORDER BY balance DESC) AS rnk
    FROM Accounts_table
);
SELECT balance
FROM BalanceRank
WHERE rnk = 2;

*/


--Find customers who performed more than 2 transactions
SELECT c.customerName,
       COUNT(t.transactionID) AS Transaction_Count
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID
JOIN transactions_table t
ON a.accountID = t.accountID
GROUP BY c.customerName
HAVING COUNT(t.transactionID) > 2;



--Display customer-wise minimum and maximum transaction amounts

SELECT c.customerName,
       MIN(t.amount) AS Minimum_Transaction,
       MAX(t.amount) AS Maximum_Transaction
FROM customers_table c
JOIN Accounts_table a
ON c.customerID = a.customerID
JOIN transactions_table t
ON a.accountID = t.accountID
GROUP BY c.customerName;

