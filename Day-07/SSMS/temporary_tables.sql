-- Q1. Store high salary employees in a temporary table.

DROP TABLE IF EXISTS #HighSalary;

SELECT *
INTO #HighSalary
FROM Employees
WHERE Salary > 40000;

-- Q2. Display high salary employees.

SELECT * FROM #HighSalary;

-- Q3. Calculate their average salary.

SELECT AVG(Salary) AS Average_Salary
FROM #HighSalary;

-- Q4. Count high salary employees.

SELECT COUNT(*) AS Employee_Count
FROM #HighSalary;

-- Q5. Remove the temporary table.

DROP TABLE #HighSalary;
