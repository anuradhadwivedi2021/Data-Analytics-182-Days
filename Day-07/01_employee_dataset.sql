-- Employee dataset for ranking practice

DROP TABLE IF EXISTS #Employees;

CREATE TABLE #Employees (
    Emp_ID INT,
    Emp_Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

INSERT INTO #Employees VALUES
(1, 'Anuradha', 'AI/ML', 35000),
(2, 'Rahul', 'Development', 45000),
(3, 'Priya', 'Analytics', 40000),
(4, 'Amit', 'AI/ML', 55000),
(5, 'Neha', 'HR', 30000),
(6, 'Rohit', 'Development', 45000),
(7, 'Sneha', 'Analytics', 60000);

SELECT * FROM #Employees;
