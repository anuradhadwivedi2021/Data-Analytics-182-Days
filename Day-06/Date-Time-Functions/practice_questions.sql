-- Q1. Display the current date and time.

SELECT GETDATE() AS Current_Date_Time;


-- Q2. Find employees who joined in 2026.

SELECT *
FROM Employees
WHERE YEAR(Joining_Date) = 2026;


-- Q3. Find employees who joined in January.

SELECT *
FROM Employees
WHERE MONTH(Joining_Date) = 1;


-- Q4. Display the joining month name.

SELECT Emp_Name,
DATENAME(MONTH, Joining_Date) AS Joining_Month
FROM Employees;


-- Q5. Calculate the number of days worked.

SELECT Emp_Name,
DATEDIFF(DAY, Joining_Date, GETDATE()) AS Working_Days
FROM Employees;


-- Q6. Calculate probation completion date.
-- Assume a six-month probation period.

SELECT Emp_Name,
DATEADD(MONTH, 6, Joining_Date) AS Probation_End
FROM Employees;


-- Q7. Display the last date of joining month.

SELECT Emp_Name,
EOMONTH(Joining_Date) AS Month_End
FROM Employees;


-- Q8. Find employees who joined within the last year.

SELECT *
FROM Employees
WHERE Joining_Date >= DATEADD(YEAR, -1, CAST(GETDATE() AS DATE))
AND Joining_Date <= CAST(GETDATE() AS DATE);


-- Q9. Display the joining weekday.

SELECT Emp_Name,
DATENAME(WEEKDAY, Joining_Date) AS Joining_Day
FROM Employees;


-- Q10. Count employees by joining year.

SELECT YEAR(Joining_Date) AS Joining_Year,
COUNT(*) AS Total_Employees
FROM Employees
GROUP BY YEAR(Joining_Date);
