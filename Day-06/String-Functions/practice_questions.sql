-- Q1. Convert employee names into uppercase.

SELECT UPPER(Emp_Name) AS Employee_Name
FROM Employees;


-- Q2. Convert employee names into lowercase.

SELECT LOWER(Emp_Name) AS Employee_Name
FROM Employees;


-- Q3. Calculate the length of every employee name.

SELECT Emp_Name,
LEN(Emp_Name) AS Name_Length
FROM Employees;


-- Q4. Generate a company email address.

SELECT Emp_Name,
CONCAT(LOWER(Emp_Name), '@company.com') AS Email
FROM Employees;


-- Q5. Extract the first three characters of names.

SELECT Emp_Name,
LEFT(Emp_Name, 3) AS Short_Name
FROM Employees;


-- Q6. Extract the last two characters of names.

SELECT Emp_Name,
RIGHT(Emp_Name, 2) AS Last_Characters
FROM Employees;


-- Q7. Extract characters from position 2 to 4.

SELECT Emp_Name,
SUBSTRING(Emp_Name, 2, 3) AS Extracted_Name
FROM Employees;


-- Q8. Replace spaces in a department name.

SELECT Dept_Name,
REPLACE(Dept_Name, ' ', '_') AS Updated_Name
FROM Departments;


-- Q9. Remove unnecessary spaces from a name.

SELECT TRIM('   Anuradha   ') AS Clean_Name;


-- Q10. Find employees whose names contain 'a'.

SELECT *
FROM Employees
WHERE LOWER(Emp_Name) LIKE '%a%';
