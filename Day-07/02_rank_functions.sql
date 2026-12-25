-- Run 01_employee_dataset.sql first
-- Use the same SSMS connection

SELECT *,
ROW_NUMBER() OVER (ORDER BY Salary DESC, Emp_ID) AS Row_Num
FROM #Employees;

SELECT *,
RANK() OVER (ORDER BY Salary DESC) AS Salary_Rank
FROM #Employees;

SELECT *,
DENSE_RANK() OVER (ORDER BY Salary DESC) AS Dense_Rank
FROM #Employees;

SELECT *,
DENSE_RANK() OVER (
    PARTITION BY Department
    ORDER BY Salary DESC
) AS Department_Rank
FROM #Employees;

SELECT *,
NTILE(3) OVER (ORDER BY Salary DESC) AS Salary_Group
FROM #Employees;
