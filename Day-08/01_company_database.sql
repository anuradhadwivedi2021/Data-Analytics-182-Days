-- Company Database Practice
-- Temporary tables for safe practice

DROP TABLE IF EXISTS #Employees;
DROP TABLE IF EXISTS #Departments;

CREATE TABLE #Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO #Departments VALUES
(101, 'AI/ML'),
(102, 'Software Development'),
(103, 'Data Analytics'),
(104, 'HR'),
(105, 'Cyber Security');

CREATE TABLE #Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Dept_ID INT,
    Salary INT,
    Joining_Date DATE
);

INSERT INTO #Employees VALUES
(1, 'Anuradha', 101, 35000, '2026-01-10'),
(2, 'Rahul', 102, 45000, '2025-06-15'),
(3, 'Priya', 103, 40000, '2026-03-20'),
(4, 'Amit', 101, 55000, '2024-08-12'),
(5, 'Neha', 104, 30000, '2026-02-05'),
(6, 'Rohit', 102, 45000, '2025-09-18'),
(7, 'Sneha', 103, 60000, '2024-11-25'),
(8, 'Karan', NULL, 25000, '2026-07-01');

SELECT * FROM #Employees;
SELECT * FROM #Departments;
