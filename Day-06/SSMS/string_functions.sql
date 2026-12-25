-- Q1. Convert employee names to uppercase.

SELECT UPPER(Emp_Name) AS Employee_Name
FROM Employees;

-- Q2. Generate company email addresses.

SELECT Emp_Name,
CONCAT(LOWER(Emp_Name), '@company.com') AS Email
FROM Employees;

-- Q3. Generate employee identification codes.

SELECT Emp_Name,
CONCAT(UPPER(LEFT(Emp_Name, 3)), Emp_ID) AS Employee_Code
FROM Employees;

-- Q4. Find employees with names longer than five characters.

SELECT *
FROM Employees
WHERE LEN(Emp_Name) > 5;

-- Q5. Clean unwanted spaces from admission data.

SELECT TRIM('   Pune Institute   ') AS Clean_Name;
