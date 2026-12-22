CREATE DATABASE SQLPracticeDB;
GO
USE SQLPracticeDB;
GO

CREATE TABLE Employee
(
    Emp_ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Department VARCHAR(30),
    Salary DECIMAL(10,2),
    Age INT,
    City VARCHAR(30),
    Joining_Date DATE
);

INSERT INTO Employee VALUES
(101,'Rahul','IT',35000,24,'Pune','2024-01-10'),
(102,'Priya','HR',28000,25,'Mumbai','2023-05-15'),
(103,'Anuradha','IT',45000,21,'Pune','2025-02-20'),
(104,'Neha','Finance',40000,26,'Delhi','2022-08-12'),
(105,'Amit','Sales',25000,23,'Pune','2024-06-18'),
(106,'Rohan','IT',55000,28,'Mumbai','2021-03-25'),
(107,'Sneha','HR',32000,24,'Delhi','2023-09-10'),
(108,'Karan','Sales',30000,25,'Pune','2024-11-05'),
(109,'Pooja','Finance',48000,27,'Mumbai','2022-12-15'),
(110,'Vijay','IT',60000,30,'Pune','2020-07-20');

SELECT * FROM Employee;
