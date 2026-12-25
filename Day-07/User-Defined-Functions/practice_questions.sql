-- Q1. Create a function to calculate annual salary.

CREATE OR ALTER FUNCTION dbo.AnnualSalary
(
    @Salary DECIMAL(12,2)
)
RETURNS DECIMAL(14,2)
AS
BEGIN
    RETURN @Salary * 12;
END;
GO

SELECT Emp_Name,
dbo.AnnualSalary(Salary) AS Annual_Salary
FROM Employees;
GO


-- Q2. Create a function to calculate a 10% bonus.

CREATE OR ALTER FUNCTION dbo.CalculateBonus
(
    @Salary DECIMAL(12,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @Salary * 0.10;
END;
GO

SELECT Emp_Name,
dbo.CalculateBonus(Salary) AS Bonus
FROM Employees;
GO


-- Q3. Create a function to calculate final salary.

CREATE OR ALTER FUNCTION dbo.FinalSalary
(
    @Salary DECIMAL(12,2)
)
RETURNS DECIMAL(14,2)
AS
BEGIN
    RETURN @Salary + (@Salary * 0.10);
END;
GO

SELECT Emp_Name,
dbo.FinalSalary(Salary) AS Final_Salary
FROM Employees;
GO


-- Q4. Create a function to classify salary levels.

CREATE OR ALTER FUNCTION dbo.SalaryCategory
(
    @Salary DECIMAL(12,2)
)
RETURNS VARCHAR(20)
AS
BEGIN
    RETURN CASE
        WHEN @Salary >= 50000 THEN 'High'
        WHEN @Salary >= 30000 THEN 'Medium'
        ELSE 'Low'
    END;
END;
GO

SELECT Emp_Name, Salary,
dbo.SalaryCategory(Salary) AS Category
FROM Employees;
GO


-- Q5. Create a table-valued function to find
-- employees earning above a specified salary.

CREATE OR ALTER FUNCTION dbo.HighSalaryEmployees
(
    @MinSalary DECIMAL(12,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM dbo.Employees
    WHERE Salary > @MinSalary
);
GO

SELECT *
FROM dbo.HighSalaryEmployees(40000);
GO
