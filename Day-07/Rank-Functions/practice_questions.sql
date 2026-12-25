-- Q1. Assign a unique row number by salary.

SELECT Emp_Name, Salary,
ROW_NUMBER() OVER (
    ORDER BY Salary DESC, Emp_ID
) AS Row_Num
FROM Employees;


-- Q2. Rank employees by salary.

SELECT Emp_Name, Salary,
RANK() OVER (
    ORDER BY Salary DESC
) AS Salary_Rank
FROM Employees;


-- Q3. Rank employees without skipping ranks.

SELECT Emp_Name, Salary,
DENSE_RANK() OVER (
    ORDER BY Salary DESC
) AS Salary_Rank
FROM Employees;


-- Q4. Rank employees within each department.

SELECT Emp_Name, Dept_ID, Salary,
DENSE_RANK() OVER (
    PARTITION BY Dept_ID
    ORDER BY Salary DESC
) AS Department_Rank
FROM Employees
WHERE Dept_ID IS NOT NULL;


-- Q5. Divide employees into four salary groups.

SELECT Emp_Name, Salary,
NTILE(4) OVER (
    ORDER BY Salary DESC, Emp_ID
) AS Salary_Group
FROM Employees;


-- Q6. Rank employees by joining date.

SELECT Emp_Name, Joining_Date,
RANK() OVER (
    ORDER BY Joining_Date
) AS Seniority_Rank
FROM Employees;


-- Q7. Compare RANK and DENSE_RANK.

SELECT Emp_Name, Salary,
RANK() OVER (ORDER BY Salary DESC) AS Rank_Value,
DENSE_RANK() OVER (ORDER BY Salary DESC) AS Dense_Rank_Value
FROM Employees;


-- Q8. Assign row numbers within each department.

SELECT Emp_Name, Dept_ID,
ROW_NUMBER() OVER (
    PARTITION BY Dept_ID
    ORDER BY Emp_ID
) AS Employee_Number
FROM Employees;
