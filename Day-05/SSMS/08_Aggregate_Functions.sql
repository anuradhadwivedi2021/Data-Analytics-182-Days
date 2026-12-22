USE SQLPracticeDB;

-- Q36. Find employee count, total and average salary.
SELECT
    COUNT(*) AS Total_Employees,
    SUM(Salary) AS Total_Salary,
    AVG(Salary) AS Average_Salary
FROM Employee;

-- Q37. Find maximum and minimum salary.
SELECT
    MAX(Salary) AS Maximum_Salary,
    MIN(Salary) AS Minimum_Salary
FROM Employee;
