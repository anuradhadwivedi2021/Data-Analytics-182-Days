USE SQLPracticeDB;

-- Q1. Create a Student table.
CREATE TABLE Student
(
    ID INT,
    Name VARCHAR(50),
    Age INT,
    Marks INT
);

-- Q2. Add an Email column.
ALTER TABLE Student ADD Email VARCHAR(100);

-- Q3. Change the Name column data type.
ALTER TABLE Student ALTER COLUMN Name VARCHAR(100);

-- Q4. Remove the Email column.
ALTER TABLE Student DROP COLUMN Email;

-- Q5. Rename the Student table.
EXEC sp_rename 'Student', 'StudentDetails';
