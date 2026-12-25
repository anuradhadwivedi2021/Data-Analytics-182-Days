-- Q1. Rank employees by salary.

SELECT Emp_Name, Salary,
RANK() OVER (ORDER BY Salary DESC) AS Salary_Rank
FROM Employees;

-- Q2. Rank employees without skipping ranks.

SELECT Emp_Name, Salary,
DENSE_RANK() OVER (ORDER BY Salary DESC) AS Salary_Rank
FROM Employees;

-- Q3. Assign unique row numbers.

SELECT Emp_Name, Salary,
ROW_NUMBER() OVER (
    ORDER BY Salary DESC, Emp_ID
) AS Row_Num
FROM Employees;

-- Q4. Rank employees within each department.

SELECT Emp_Name, Dept_ID, Salary,
DENSE_RANK() OVER (
    PARTITION BY Dept_ID
    ORDER BY Salary DESC
) AS Department_Rank
FROM Employees;

-- Q5. Divide employees into four salary groups.

SELECT Emp_Name, Salary,
NTILE(4) OVER (
    ORDER BY Salary DESC, Emp_ID
) AS Salary_Group
FROM Employees;
