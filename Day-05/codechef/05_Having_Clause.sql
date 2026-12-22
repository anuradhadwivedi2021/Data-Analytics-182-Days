-- Q5. Find departments with an average salary above 35000.

SELECT Department,
       AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY Department
HAVING AVG(Salary) > 35000;
