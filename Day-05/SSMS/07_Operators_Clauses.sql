USE SQLPracticeDB;

-- Q31. Display employees with salary above 30000
-- and age below 26.
SELECT * FROM Employee
WHERE Salary > 30000 AND Age < 26;

-- Q32. Display employees with salary between
-- 30000 and 50000.
SELECT * FROM Employee
WHERE Salary BETWEEN 30000 AND 50000;

-- Q33. Display employees from IT or HR.
SELECT * FROM Employee
WHERE Department IN ('IT','HR');

-- Q34. Display employee names starting with A.
SELECT * FROM Employee
WHERE Name LIKE 'A%';

-- Q35. Display the top three highest-paid employees.
SELECT TOP 3 * FROM Employee
ORDER BY Salary DESC, Emp_ID ASC;
