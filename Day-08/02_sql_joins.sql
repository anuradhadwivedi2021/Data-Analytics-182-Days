-- Run 01_company_database.sql first
-- Use the same SSMS connection

-- INNER JOIN
SELECT E.Emp_Name, D.Dept_Name
FROM #Employees E
INNER JOIN #Departments D
ON E.Dept_ID = D.Dept_ID;

-- LEFT JOIN
SELECT E.Emp_Name, D.Dept_Name
FROM #Employees E
LEFT JOIN #Departments D
ON E.Dept_ID = D.Dept_ID;

-- RIGHT JOIN
SELECT E.Emp_Name, D.Dept_Name
FROM #Employees E
RIGHT JOIN #Departments D
ON E.Dept_ID = D.Dept_ID;

-- FULL OUTER JOIN
SELECT E.Emp_Name, D.Dept_Name
FROM #Employees E
FULL OUTER JOIN #Departments D
ON E.Dept_ID = D.Dept_ID;

-- CROSS JOIN
SELECT E.Emp_Name, D.Dept_Name
FROM #Employees E
CROSS JOIN #Departments D;

-- SELF JOIN: Employees in the same department
SELECT A.Emp_Name AS Employee1,
       B.Emp_Name AS Employee2
FROM #Employees A
INNER JOIN #Employees B
ON A.Dept_ID = B.Dept_ID
AND A.Emp_ID < B.Emp_ID;
