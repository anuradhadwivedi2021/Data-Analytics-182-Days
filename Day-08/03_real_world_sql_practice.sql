-- Real World SQL Practice
-- Run 01_company_database.sql first

-- Q1. Employee name, department and salary

SELECT E.Emp_Name, D.Dept_Name, E.Salary
FROM #Employees E
INNER JOIN #Departments D
ON E.Dept_ID = D.Dept_ID;


-- Q2. All employees including unassigned employees

SELECT E.Emp_Name, D.Dept_Name
FROM #Employees E
LEFT JOIN #Departments D
ON E.Dept_ID = D.Dept_ID;


-- Q3. Departments without employees

SELECT D.Dept_Name
FROM #Departments D
LEFT JOIN #Employees E
ON D.Dept_ID = E.Dept_ID
WHERE E.Emp_ID IS NULL;


-- Q4. Total salary expenditure by department

SELECT D.Dept_Name,
       COALESCE(SUM(E.Salary), 0) AS Total_Salary
FROM #Departments D
LEFT JOIN #Employees E
ON D.Dept_ID = E.Dept_ID
GROUP BY D.Dept_Name;


-- Q5. Departments with average salary above 40000

SELECT D.Dept_Name,
       AVG(CAST(E.Salary AS DECIMAL(12,2))) AS Average_Salary
FROM #Employees E
INNER JOIN #Departments D
ON E.Dept_ID = D.Dept_ID
GROUP BY D.Dept_Name
HAVING AVG(CAST(E.Salary AS DECIMAL(12,2))) > 40000;


-- Q6. Highest and lowest salary by department

SELECT D.Dept_Name,
       MAX(E.Salary) AS Highest_Salary,
       MIN(E.Salary) AS Lowest_Salary
FROM #Employees E
INNER JOIN #Departments D
ON E.Dept_ID = D.Dept_ID
GROUP BY D.Dept_Name;


-- Q7. Employee salary ranking by department

SELECT Emp_Name, Dept_ID, Salary,
       DENSE_RANK() OVER (
           PARTITION BY Dept_ID
           ORDER BY Salary DESC
       ) AS Salary_Rank
FROM #Employees;


-- Q8. Employees who joined in 2026

SELECT *
FROM #Employees
WHERE YEAR(Joining_Date) = 2026;


-- Q9. Uppercase names and annual salary

SELECT UPPER(Emp_Name) AS Employee_Name,
       Salary * 12 AS Annual_Salary
FROM #Employees;


-- Q10. Employee count including empty departments

SELECT D.Dept_Name,
       COUNT(E.Emp_ID) AS Employee_Count
FROM #Departments D
LEFT JOIN #Employees E
ON D.Dept_ID = E.Dept_ID
GROUP BY D.Dept_Name;
