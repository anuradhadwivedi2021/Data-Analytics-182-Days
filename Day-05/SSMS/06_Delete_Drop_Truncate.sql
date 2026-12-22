USE SQLPracticeDB;

-- Q26. Create a Demo table and insert five records.
CREATE TABLE Demo
(
    ID INT,
    Name VARCHAR(50)
);

INSERT INTO Demo VALUES
(1,'Rahul'),
(2,'Priya'),
(3,'Anuradha'),
(4,'Neha'),
(5,'Amit');

-- Q27. Delete one record.
DELETE FROM Demo WHERE ID = 2;

-- Q28. Delete all records.
DELETE FROM Demo;

-- Q29. Insert records again and truncate the table.
INSERT INTO Demo VALUES
(1,'Rahul'),
(2,'Priya'),
(3,'Anuradha');

TRUNCATE TABLE Demo;

-- Q30. Drop the Demo table.
DROP TABLE Demo;
