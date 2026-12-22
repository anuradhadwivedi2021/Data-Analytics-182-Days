-- Q2. Display the five highest-paid employees.

SELECT TOP 5 *
FROM Employee
ORDER BY Salary DESC, Emp_ID ASC;
