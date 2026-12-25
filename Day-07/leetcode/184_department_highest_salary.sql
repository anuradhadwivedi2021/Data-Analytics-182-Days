-- LeetCode 184: Department Highest Salary
-- https://leetcode.com/problems/department-highest-salary/
-- Find the highest paid employees in each department.
-- Includes tied salaries.
-- MySQL 8+ solution

WITH Ranked AS (
    SELECT name, salary, departmentId,
    DENSE_RANK() OVER (
        PARTITION BY departmentId
        ORDER BY salary DESC
    ) AS salary_rank
    FROM Employee
)
SELECT D.name AS Department,
R.name AS Employee,
R.salary AS Salary
FROM Ranked R
JOIN Department D
ON R.departmentId = D.id
WHERE R.salary_rank = 1;
