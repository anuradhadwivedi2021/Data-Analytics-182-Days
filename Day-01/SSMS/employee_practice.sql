-- Day 1 | SQL Server Management Studio
-- Reuse the practice database if it already exists.
-- If your Employees table already has data, the setup leaves it unchanged.

-- Q1. Create and select the practice database.
IF DB_ID(N'PlacementDB') IS NULL
    EXEC(N'CREATE DATABASE PlacementDB');
GO

USE PlacementDB;
GO

-- Q2. Create the employee table with constraints.
IF OBJECT_ID(N'dbo.Employees', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Employees (
        EmpID      INT PRIMARY KEY,
        Name       VARCHAR(50) NOT NULL,
        Age        INT CHECK (Age >= 18),
        City       VARCHAR(50),
        Salary     INT,
        Department VARCHAR(50)
    );
END;
GO

-- Q3. Add the ten practice records only when the table is empty.
IF NOT EXISTS (SELECT 1 FROM dbo.Employees)
BEGIN
    INSERT INTO dbo.Employees (EmpID, Name, Age, City, Salary, Department)
    VALUES
        (101, 'Rahul', 23, 'Pune',   35000, 'IT'),
        (102, 'Priya', 24, 'Mumbai', 45000, 'HR'),
        (103, 'Amit',  25, 'Delhi',  50000, 'IT'),
        (104, 'Neha',  22, 'Pune',   28000, 'Sales'),
        (105, 'Riya',  26, 'Mumbai', 60000, 'Finance'),
        (106, 'Ankit', 27, 'Pune',   55000, 'IT'),
        (107, 'Sneha', 23, 'Delhi',  32000, 'HR'),
        (108, 'Rohit', 28, 'Mumbai', 70000, 'Finance'),
        (109, 'Pooja', 24, 'Pune',   40000, 'Sales'),
        (110, 'Aman',  25, 'Delhi',  48000, 'IT');
END;

SELECT * FROM dbo.Employees;

-- Q4. List Pune employees earning more than 30000, highest salary first.
SELECT *
FROM dbo.Employees
WHERE City = 'Pune' AND Salary > 30000
ORDER BY Salary DESC;

-- Q5. Summarize salaries for each department.
SELECT Department,
       COUNT(*) AS TotalEmployees,
       MAX(Salary) AS MaximumSalary,
       MIN(Salary) AS MinimumSalary,
       AVG(CAST(Salary AS DECIMAL(12, 2))) AS AverageSalary,
       SUM(Salary) AS TotalSalary
FROM dbo.Employees
GROUP BY Department
ORDER BY Department;
