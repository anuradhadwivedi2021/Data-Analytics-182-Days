-- Q1. Find employees who joined in 2026.

SELECT *
FROM Employees
WHERE YEAR(Joining_Date) = 2026;

-- Q2. Calculate total working days.

SELECT Emp_Name,
DATEDIFF(DAY, Joining_Date, GETDATE()) AS Working_Days
FROM Employees;

-- Q3. Calculate six-month probation completion date.

SELECT Emp_Name,
DATEADD(MONTH, 6, Joining_Date) AS Probation_End
FROM Employees;

-- Q4. Count employees by joining year.

SELECT YEAR(Joining_Date) AS Joining_Year,
COUNT(*) AS Total_Employees
FROM Employees
GROUP BY YEAR(Joining_Date);

-- Q5. Display employees' joining month names.

SELECT Emp_Name,
DATENAME(MONTH, Joining_Date) AS Joining_Month
FROM Employees;
