-- Q1. Calculate a 12.5% bonus for every employee.

SELECT Emp_Name, Salary,
ROUND(Salary * 0.125, 2) AS Bonus
FROM Employees;


-- Q2. Calculate the absolute difference between
-- each employee salary and the target salary of 50000.

SELECT Emp_Name,
ABS(Salary - 50000) AS Salary_Difference
FROM Employees;


-- Q3. Calculate monthly salary after a 10% increment.

SELECT Emp_Name,
ROUND(Salary * 1.10, 2) AS Updated_Salary
FROM Employees;


-- Q4. Round employee daily salary upward.
-- Assume 30 working days.

SELECT Emp_Name,
CEILING(Salary / 30) AS Daily_Salary
FROM Employees;


-- Q5. Round employee daily salary downward.

SELECT Emp_Name,
FLOOR(Salary / 30) AS Daily_Salary
FROM Employees;


-- Q6. Calculate the square of 12.

SELECT POWER(12, 2) AS Result;


-- Q7. Calculate the square root of 625.

SELECT SQRT(625) AS Result;


-- Q8. Find employees with even employee IDs.

SELECT *
FROM Employees
WHERE Emp_ID % 2 = 0;


-- Q9. Calculate salary after 5% annual growth
-- for three consecutive years.

SELECT Emp_Name,
ROUND(Salary * POWER(1.05, 3), 2) AS Future_Salary
FROM Employees;


-- Q10. Calculate the annual salary of each employee.

SELECT Emp_Name,
Salary * 12 AS Annual_Salary
FROM Employees;
