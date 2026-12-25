-- Q1. Create a function to calculate annual salary.

CREATE OR ALTER FUNCTION dbo.JourneyAnnualSalary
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
dbo.JourneyAnnualSalary(Salary) AS Annual_Salary
FROM Employees;
GO

-- Q2. Create a function to calculate a 10% bonus.

CREATE OR ALTER FUNCTION dbo.JourneyBonus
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
dbo.JourneyBonus(Salary) AS Bonus
FROM Employees;
GO
