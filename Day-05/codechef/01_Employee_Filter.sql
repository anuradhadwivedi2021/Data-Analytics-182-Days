-- Q1. Display IT employees earning more than 30000.

SELECT *
FROM Employee
WHERE Department = 'IT'
AND Salary > 30000;
