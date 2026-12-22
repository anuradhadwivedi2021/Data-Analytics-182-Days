USE SQLPracticeDB;

-- Q38. Find department-wise employee count
-- and average salary.
SELECT Department,
       COUNT(*) AS Total_Employees,
       AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY Department;

-- Q39. Display departments having more than
-- two employees and average salary above 30000.
SELECT Department,
       COUNT(*) AS Total_Employees,
       AVG(Salary) AS Average_Salary
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 2
AND AVG(Salary) > 30000;
