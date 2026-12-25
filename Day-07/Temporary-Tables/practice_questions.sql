-- Q1. Create a temporary table for high salary employees.

DROP TABLE IF EXISTS #HighSalary;

SELECT *
INTO #HighSalary
FROM Employees
WHERE Salary > 40000;


-- Q2. Display temporary table records.

SELECT *
FROM #HighSalary;


-- Q3. Count high salary employees.

SELECT COUNT(*) AS Total_Employees
FROM #HighSalary;


-- Q4. Calculate their average salary.

SELECT AVG(Salary) AS Average_Salary
FROM #HighSalary;


-- Q5. Create a department salary summary.

DROP TABLE IF EXISTS #DepartmentSummary;

SELECT Dept_ID,
COUNT(*) AS Total_Employees,
SUM(Salary) AS Total_Salary,
AVG(Salary) AS Average_Salary
INTO #DepartmentSummary
FROM Employees
WHERE Dept_ID IS NOT NULL
GROUP BY Dept_ID;


-- Q6. Display department salary summary.

SELECT *
FROM #DepartmentSummary;


-- Q7. Delete temporary tables after use.

DROP TABLE #HighSalary;
DROP TABLE #DepartmentSummary;
