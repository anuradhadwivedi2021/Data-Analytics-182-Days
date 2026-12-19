-- Day 2 | SQL Server | Filtering and sorting employee records
-- Run the whole script in one SSMS window. The temporary table belongs
-- to this session. If you already created it, the script reuses it.

IF OBJECT_ID('tempdb..#Day2Employee') IS NULL
BEGIN
    CREATE TABLE #Day2Employee (
        EmployeeID INT PRIMARY KEY,
        Name       VARCHAR(50),
        Department VARCHAR(50),
        Salary     INT,
        City       VARCHAR(50),
        Age        INT
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM #Day2Employee)
BEGIN
    INSERT INTO #Day2Employee (EmployeeID, Name, Department, Salary, City, Age)
    VALUES
        (101, 'Rahul',  'IT',      45000, 'Pune',   24),
        (102, 'Priya',  'HR',      35000, 'Mumbai', 25),
        (103, 'Amit',   'Finance', 55000, 'Delhi',  28),
        (104, 'Neha',   'IT',      65000, 'Pune',   26),
        (105, 'Rohit',  'Sales',   30000, 'Mumbai', 23),
        (106, 'Sneha',  'IT',      70000, 'Delhi',  29),
        (107, 'Arjun',  'HR',      40000, 'Pune',   24),
        (108, 'Pooja',  'Finance', 50000, 'Mumbai', 27),
        (109, 'Karan',  'Sales',   32000, 'Delhi',  22),
        (110, 'Anjali', 'IT',      60000, 'Pune',   25);
END;
GO

-- Q1. Salaries above 40000. The strict comparison excludes Arjun.
SELECT *
FROM #Day2Employee
WHERE Salary > 40000;

-- Q2. Names and salaries of IT employees in Pune.
SELECT Name, Salary
FROM #Day2Employee
WHERE Department = 'IT'
  AND City = 'Pune';

-- Q3. Employees in either Pune or Mumbai.
-- Equivalent filter: WHERE City IN ('Pune', 'Mumbai')
SELECT *
FROM #Day2Employee
WHERE City = 'Pune' OR City = 'Mumbai';

-- Q4. List salaries from highest to lowest.
SELECT Name, Salary
FROM #Day2Employee
ORDER BY Salary DESC;

-- Q5. Employees over 24 earning at least 50000, sorted by name.
-- The inclusive salary limit keeps Pooja in the results.
SELECT *
FROM #Day2Employee
WHERE Age > 24
  AND Salary >= 50000
ORDER BY Name ASC;

-- Q6. Apply the same salary condition to both IT and HR.
-- Equivalent filter: WHERE Department IN ('IT', 'HR') AND Salary > 40000
SELECT *
FROM #Day2Employee
WHERE (Department = 'IT' OR Department = 'HR')
  AND Salary > 40000;
