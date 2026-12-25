-- Q1. Calculate employee salary after 15% increment.

SELECT Emp_Name, Salary,
ROUND(Salary * 1.15, 2) AS Updated_Salary
FROM Employees;

-- Q2. Calculate monthly salary difference from 50000.

SELECT Emp_Name,
ABS(Salary - 50000) AS Salary_Difference
FROM Employees;

-- Q3. Calculate daily salary rounded upward.

SELECT Emp_Name,
CEILING(Salary / 30.0) AS Daily_Salary
FROM Employees;

-- Q4. Calculate salary after three annual increments of 5%.

SELECT Emp_Name,
ROUND(Salary * POWER(1.05, 3), 2) AS Future_Salary
FROM Employees;

-- Q5. Calculate annual salary.

SELECT Emp_Name, Salary * 12 AS Annual_Salary
FROM Employees;
