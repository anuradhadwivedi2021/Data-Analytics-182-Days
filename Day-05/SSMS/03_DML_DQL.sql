USE SQLPracticeDB;

-- Q6. Display all employee records.
SELECT * FROM Employee;

-- Q7. Display employee names and salaries.
SELECT Name, Salary FROM Employee;

-- Q8. Insert a new employee.
INSERT INTO Employee VALUES
(111,'Riya','IT',42000,23,'Pune','2026-01-10');

-- Q9. Update Rahul's salary.
UPDATE Employee SET Salary = 38000
WHERE Emp_ID = 101;

-- Q10. Change Priya's city to Pune.
UPDATE Employee SET City = 'Pune'
WHERE Emp_ID = 102;

-- Q11. Display unique departments.
SELECT DISTINCT Department FROM Employee;

-- Q12. Display unique cities.
SELECT DISTINCT City FROM Employee;

-- Q13. Increase IT employee salaries by 5000.
UPDATE Employee SET Salary = Salary + 5000
WHERE Department = 'IT';

-- Q14. Delete the newly inserted employee.
DELETE FROM Employee WHERE Emp_ID = 111;

-- Q15. Display employee names using an alias.
SELECT Name AS Employee_Name FROM Employee;
