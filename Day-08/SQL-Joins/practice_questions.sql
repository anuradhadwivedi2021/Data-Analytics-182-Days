-- Q1. Display employees with their department names.

SELECT E.Emp_Name, D.Dept_Name
FROM Employees E
INNER JOIN Departments D
ON E.Dept_ID = D.Dept_ID;


-- Q2. Display all employees including unassigned ones.

SELECT E.Emp_Name, D.Dept_Name
FROM Employees E
LEFT JOIN Departments D
ON E.Dept_ID = D.Dept_ID;


-- Q3. Display all departments including empty ones.

SELECT E.Emp_Name, D.Dept_Name
FROM Employees E
RIGHT JOIN Departments D
ON E.Dept_ID = D.Dept_ID;


-- Q4. Display matched and unmatched records.

SELECT E.Emp_Name, D.Dept_Name
FROM Employees E
FULL OUTER JOIN Departments D
ON E.Dept_ID = D.Dept_ID;


-- Q5. Display all employee-department combinations.

SELECT E.Emp_Name, D.Dept_Name
FROM Employees E
CROSS JOIN Departments D;


-- Q6. Find employees working in the same department.

SELECT A.Emp_Name AS Employee_1,
B.Emp_Name AS Employee_2
FROM Employees A
INNER JOIN Employees B
ON A.Dept_ID = B.Dept_ID
AND A.Emp_ID < B.Emp_ID;


-- Q7. Find employees without departments.

SELECT E.Emp_Name
FROM Employees E
LEFT JOIN Departments D
ON E.Dept_ID = D.Dept_ID
WHERE D.Dept_ID IS NULL;


-- Q8. Find departments without employees.

SELECT D.Dept_Name
FROM Departments D
LEFT JOIN Employees E
ON D.Dept_ID = E.Dept_ID
WHERE E.Emp_ID IS NULL;


-- Q9. Display employees working in AI/ML.

SELECT E.Emp_Name, E.Salary
FROM Employees E
INNER JOIN Departments D
ON E.Dept_ID = D.Dept_ID
WHERE D.Dept_Name = 'AI/ML';


-- Q10. Count employees in every department.

SELECT D.Dept_Name,
COUNT(E.Emp_ID) AS Total_Employees
FROM Departments D
LEFT JOIN Employees E
ON D.Dept_ID = E.Dept_ID
GROUP BY D.Dept_Name;
