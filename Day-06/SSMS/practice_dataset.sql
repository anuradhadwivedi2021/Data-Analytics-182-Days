-- Run once in a fresh practice database.
-- SQL Server syntax.

CREATE TABLE dbo.Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO dbo.Departments VALUES
(101, 'AI/ML'),
(102, 'Development'),
(103, 'Analytics'),
(104, 'HR'),
(105, 'Cyber Security');

CREATE TABLE dbo.Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Dept_ID INT,
    Salary DECIMAL(12,2),
    Joining_Date DATE
);

INSERT INTO dbo.Employees VALUES
(1, 'Anuradha', 101, 35000, '2026-01-10'),
(2, 'Rahul', 102, 45000, '2025-06-15'),
(3, 'Priya', 103, 40000, '2026-03-20'),
(4, 'Amit', 101, 55000, '2024-08-12'),
(5, 'Neha', 104, 30000, '2026-02-05'),
(6, 'Rohit', 102, 45000, '2025-09-18'),
(7, 'Sneha', 103, 60000, '2024-11-25'),
(8, 'Karan', NULL, 25000, '2026-07-01');

CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Price DECIMAL(10,2),
    Quantity INT
);

INSERT INTO Products VALUES
(1, 'Laptop', 45000, 10),
(2, 'Mouse', 500, 50),
(3, 'Keyboard', 1200, 20);

CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Marks INT
);

INSERT INTO Students VALUES
(1, 'Anuradha', 95),
(2, 'Rahul', 82),
(3, 'Priya', 95),
(4, 'Amit', 75),
(5, 'Neha', 88);

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'Anuradha'),
(2, 'Priya'),
(3, 'Rahul');

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(101, 1, 5000),
(102, 1, 2000),
(103, 2, 3500);
