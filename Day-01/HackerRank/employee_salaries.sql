-- HackerRank | Employee Salaries
-- HackerRank supplies the Employee table for this problem.
SELECT name
FROM Employee
WHERE salary > 2000
  AND months < 10
ORDER BY employee_id ASC;
