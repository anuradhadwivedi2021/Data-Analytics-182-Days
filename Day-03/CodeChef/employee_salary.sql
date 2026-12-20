-- Day 03 - CodeChef SQL
-- Problem: SQLPBP08
-- Topic: WHERE and ORDER BY

SELECT employee_name, company, salary
FROM Employees
WHERE category = 'Full-Time'
ORDER BY salary DESC;