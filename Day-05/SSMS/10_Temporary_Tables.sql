USE SQLPracticeDB;

-- Q40. Create a temporary table containing
-- employees with salary greater than 40000.
SELECT *
INTO #HighSalary
FROM Employee
WHERE Salary > 40000;

SELECT * FROM #HighSalary;

DROP TABLE #HighSalary;
