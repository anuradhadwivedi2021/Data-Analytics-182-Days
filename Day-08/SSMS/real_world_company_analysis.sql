-- REAL WORLD COMPANY DATABASE CHALLENGE

-- Q1. Calculate total payroll expenditure by department.

SELECT D.Dept_Name,
COALESCE(SUM(E.Salary), 0) AS Total_Payroll
FROM Departments D
LEFT JOIN Employees E
ON D.Dept_ID = E.Dept_ID
GROUP BY D.Dept_Name;

-- Q2. Find departments with average salary above 40000.

SELECT D.Dept_Name,
AVG(E.Salary) AS Average_Salary
FROM Employees E
JOIN Departments D
ON E.Dept_ID = D.Dept_ID
GROUP BY D.Dept_Name
HAVING AVG(E.Salary) > 40000;

-- Q3. Find highest and lowest salary by department.

SELECT D.Dept_Name,
MAX(E.Salary) AS Highest_Salary,
MIN(E.Salary) AS Lowest_Salary
FROM Employees E
JOIN Departments D
ON E.Dept_ID = D.Dept_ID
GROUP BY D.Dept_Name;

-- Q4. Generate department-wise salary ranking.

SELECT E.Emp_Name, D.Dept_Name, E.Salary,
DENSE_RANK() OVER (
    PARTITION BY E.Dept_ID
    ORDER BY E.Salary DESC
) AS Salary_Rank
FROM Employees E
JOIN Departments D
ON E.Dept_ID = D.Dept_ID;

-- Q5. Generate employee annual salary reports.

SELECT E.Emp_Name, D.Dept_Name,
E.Salary * 12 AS Annual_Salary
FROM Employees E
LEFT JOIN Departments D
ON E.Dept_ID = D.Dept_ID;

-- Q6. Find departments having at least two employees.

SELECT D.Dept_Name,
COUNT(E.Emp_ID) AS Employee_Count
FROM Departments D
JOIN Employees E
ON D.Dept_ID = E.Dept_ID
GROUP BY D.Dept_Name
HAVING COUNT(E.Emp_ID) >= 2;

-- Q7. Find employees hired in 2026 earning above 30000.

SELECT *
FROM Employees
WHERE YEAR(Joining_Date) = 2026
AND Salary > 30000;

-- Q8. Generate probation completion reports.

SELECT Emp_Name, Joining_Date,
DATEADD(MONTH, 6, Joining_Date) AS Probation_End,
CASE
    WHEN DATEADD(MONTH, 6, Joining_Date) <= GETDATE()
    THEN 'Completed'
    ELSE 'Pending'
END AS Probation_Status
FROM Employees;

-- Q9. Generate company email and department reports.

SELECT E.Emp_Name,
CONCAT(LOWER(E.Emp_Name), '@company.com') AS Email,
COALESCE(D.Dept_Name, 'Unassigned') AS Department
FROM Employees E
LEFT JOIN Departments D
ON E.Dept_ID = D.Dept_ID;

-- Q10. Generate a company-wide payroll dashboard.

SELECT COUNT(*) AS Total_Employees,
SUM(Salary) AS Monthly_Payroll,
SUM(Salary) * 12 AS Annual_Payroll,
AVG(Salary) AS Average_Salary,
MAX(Salary) AS Highest_Salary,
MIN(Salary) AS Lowest_Salary
FROM Employees;
