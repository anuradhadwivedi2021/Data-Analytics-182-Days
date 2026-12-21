-- ================================================
-- DAY 04 - SQL PRACTICE WITH SOLUTIONS
-- Author: Anuradha Dwivedi
-- Date: 21 December 2026
-- SQL 182 Days Learning Journey
-- Platform: Microsoft SQL Server (SSMS)
-- Total Questions: 28
-- Run in a fresh SSMS query window
-- ================================================


-- ================================================
-- SECTION A: DDL COMMANDS AND CONSTRAINTS
-- ================================================

-- Q1. Create an Employees table with constraints.

CREATE TABLE #Day4Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 18),
    Salary INT CHECK (Salary > 0),
    City VARCHAR(50) DEFAULT 'Pune',
    Department VARCHAR(50) NOT NULL
);
GO


-- Q2. Add Email column with VARCHAR(100).

ALTER TABLE #Day4Employees
ADD Email VARCHAR(100);
GO


-- Q3. Change Email data type to VARCHAR(150).

ALTER TABLE #Day4Employees
ALTER COLUMN Email VARCHAR(150);
GO


-- Q4. Remove the Email column.

ALTER TABLE #Day4Employees
DROP COLUMN Email;
GO


-- ================================================
-- SECTION B: DML COMMANDS
-- ================================================

-- Q5. Insert 10 employee records.

INSERT INTO #Day4Employees
(EmpID, EmpName, Age, Salary, City, Department)
VALUES
(101, 'Rahul', 23, 35000, 'Pune', 'IT'),
(102, 'Priya', 24, 45000, 'Mumbai', 'HR'),
(103, 'Amit', 25, 50000, 'Delhi', 'IT'),
(104, 'Neha', 22, 28000, 'Pune', 'Sales'),
(105, 'Riya', 26, 60000, 'Mumbai', 'Finance'),
(106, 'Ankit', 27, 55000, 'Pune', 'IT'),
(107, 'Sneha', 23, 32000, NULL, 'HR'),
(108, 'Rohit', 28, 70000, 'Mumbai', 'Finance'),
(109, 'Pooja', 24, 40000, 'Pune', 'Sales'),
(110, 'Aman', 25, 48000, 'Delhi', 'IT');


-- Q6. Update Rahul's salary to 42000.

UPDATE #Day4Employees
SET Salary = 42000
WHERE EmpID = 101;


-- Q7. Update Sneha's city to Bangalore.

UPDATE #Day4Employees
SET City = 'Bangalore'
WHERE EmpID = 107;


-- Q8. Insert an employee aged 16 and observe
-- the CHECK constraint violation.

BEGIN TRY

    INSERT INTO #Day4Employees
    VALUES (111, 'Karan', 16, 35000, 'Pune', 'IT');

END TRY
BEGIN CATCH

    IF ERROR_NUMBER() <> 547
        THROW;

    SELECT ERROR_MESSAGE() AS ExpectedConstraintError;

END CATCH;

-- The CHECK constraint prevents age below 18.


-- ================================================
-- SECTION C: SELECT AND ARITHMETIC OPERATORS
-- ================================================

-- Q9. Display all employee records.

SELECT *
FROM #Day4Employees;


-- Q10. Display employee names, salaries
-- and departments.

SELECT EmpName, Salary, Department
FROM #Day4Employees;


-- Q11. Calculate the annual salary of employees.

SELECT EmpName, Salary,
       Salary * 12 AS AnnualSalary
FROM #Day4Employees;


-- Q12. Calculate a 15 percent salary increment
-- without changing the original salary.

SELECT EmpName,
       Salary AS CurrentSalary,
       Salary * 0.15 AS IncrementAmount,
       Salary * 1.15 AS NewSalary
FROM #Day4Employees;


-- ================================================
-- SECTION D: COMPARISON AND LOGICAL OPERATORS
-- ================================================

-- Q13. Display employees earning more than 45000.

SELECT *
FROM #Day4Employees
WHERE Salary > 45000;


-- Q14. Display employees whose age is greater
-- than 24 AND salary is greater than 40000.

SELECT *
FROM #Day4Employees
WHERE Age > 24
AND Salary > 40000;


-- Q15. Display employees from Pune OR Mumbai.

SELECT *
FROM #Day4Employees
WHERE City = 'Pune'
OR City = 'Mumbai';


-- Q16. Display employees who do not belong
-- to the IT department.

SELECT *
FROM #Day4Employees
WHERE NOT (Department = 'IT');


-- Q17. Find employees earning between
-- 30000 and 50000.

SELECT *
FROM #Day4Employees
WHERE Salary BETWEEN 30000 AND 50000;


-- Q18. Find employees who belong to
-- IT, HR or Finance using IN.

SELECT *
FROM #Day4Employees
WHERE Department IN ('IT', 'HR', 'Finance');


-- ================================================
-- SECTION E: LIKE AND NULL OPERATORS
-- ================================================

-- Q19. Display employees whose names start with A.

SELECT *
FROM #Day4Employees
WHERE EmpName LIKE 'A%';


-- Q20. Display employees whose names end with a.

SELECT *
FROM #Day4Employees
WHERE EmpName LIKE '%a';


-- Q21. Display employees whose names contain
-- exactly five characters.

SELECT *
FROM #Day4Employees
WHERE EmpName LIKE '_____';


-- Q22. Find employees whose city is NULL
-- and employees whose city is NOT NULL.

SELECT *
FROM #Day4Employees
WHERE City IS NULL;

SELECT *
FROM #Day4Employees
WHERE City IS NOT NULL;

-- Q7 updated Sneha's city.
-- Expected: 0 NULL and 10 NOT NULL records.


-- ================================================
-- SECTION F: SQL CLAUSES
-- ================================================

-- Q23. Display unique departments
-- in alphabetical order.

SELECT DISTINCT Department
FROM #Day4Employees
ORDER BY Department ASC;


-- Q24. Find the top three highest-paid employees.

SELECT TOP (3) EmpName, Salary
FROM #Day4Employees
ORDER BY Salary DESC, EmpID ASC;


-- ================================================
-- SECTION G: MERGE COMMAND
-- ================================================

-- Q25. Create a source table and use MERGE
-- to update existing employees and insert new ones.

CREATE TABLE #NewEmployees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50) NOT NULL,
    Age INT CHECK (Age >= 18),
    Salary INT CHECK (Salary > 0),
    City VARCHAR(50) DEFAULT 'Pune',
    Department VARCHAR(50) NOT NULL
);

INSERT INTO #NewEmployees
VALUES
(101, 'Rahul', 23, 65000, 'Pune', 'IT'),
(112, 'Anuradha', 21, 75000, 'Pune', 'IT'),
(113, 'Aryan', 24, 40000, 'Delhi', 'HR');

MERGE INTO #Day4Employees AS T
USING #NewEmployees AS S
ON T.EmpID = S.EmpID

WHEN MATCHED THEN
    UPDATE SET Salary = S.Salary

WHEN NOT MATCHED BY TARGET THEN
    INSERT (
        EmpID, EmpName, Age,
        Salary, City, Department
    )
    VALUES (
        S.EmpID, S.EmpName, S.Age,
        S.Salary, S.City, S.Department
    )

OUTPUT $action AS MergeAction,
       inserted.EmpID,
       inserted.EmpName,
       inserted.Salary;

SELECT *
FROM #Day4Employees
ORDER BY EmpID;

-- Expected: 12 employee records.


-- ================================================
-- SECTION H: DELETE, TRUNCATE AND DROP
-- ================================================

-- Q26. Delete the employee whose EmpID is 113.

DELETE FROM #Day4Employees
WHERE EmpID = 113;

SELECT *
FROM #Day4Employees;

-- Expected: 11 employee records.


-- Q27. Remove all records from the source table
-- while retaining its structure.

TRUNCATE TABLE #NewEmployees;

SELECT *
FROM #NewEmployees;


-- Q28. Remove the source table completely.

DROP TABLE #NewEmployees;


-- ================================================
-- END OF DAY 04 SQL PRACTICE
-- ================================================
