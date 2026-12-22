USE SQLPracticeDB;

-- Q16. Create a source table.
CREATE TABLE NewEmployee
(
    Emp_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Q17. Insert matching and new employee records.
INSERT INTO NewEmployee VALUES
(101,'Rahul',42000),
(112,'Aakash',35000),
(113,'Meera',45000);

-- Q18. Update matching employee salaries.
MERGE INTO Employee AS Target
USING NewEmployee AS Source
ON Target.Emp_ID = Source.Emp_ID
WHEN MATCHED THEN
UPDATE SET Target.Salary = Source.Salary;

-- Q19. Insert non-matching employee records.
MERGE INTO Employee AS Target
USING NewEmployee AS Source
ON Target.Emp_ID = Source.Emp_ID
WHEN NOT MATCHED BY TARGET THEN
INSERT (Emp_ID, Name, Salary)
VALUES (Source.Emp_ID, Source.Name, Source.Salary);

-- Q20. Combine UPDATE and INSERT using MERGE.
MERGE INTO Employee AS Target
USING NewEmployee AS Source
ON Target.Emp_ID = Source.Emp_ID
WHEN MATCHED THEN
UPDATE SET Target.Name = Source.Name,
           Target.Salary = Source.Salary
WHEN NOT MATCHED BY TARGET THEN
INSERT (Emp_ID, Name, Salary)
VALUES (Source.Emp_ID, Source.Name, Source.Salary);
