-- Q4. Count employees in each department.

SELECT Department,
       COUNT(*) AS Total_Employees
FROM Employee
GROUP BY Department;
