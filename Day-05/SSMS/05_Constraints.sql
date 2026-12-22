USE SQLPracticeDB;

-- Q21. Create a PRIMARY KEY constraint.
CREATE TABLE PrimaryKeyDemo
(
    ID INT PRIMARY KEY,
    Name VARCHAR(50)
);

-- Q22. Create a NOT NULL constraint.
CREATE TABLE NotNullDemo
(
    ID INT,
    Name VARCHAR(50) NOT NULL
);

-- Q23. Create a UNIQUE constraint.
CREATE TABLE UniqueDemo
(
    ID INT,
    Email VARCHAR(100) UNIQUE
);

-- Q24. Create a CHECK constraint.
CREATE TABLE CheckDemo
(
    ID INT,
    Age INT CHECK (Age >= 18)
);

-- Q25. Create a DEFAULT constraint.
CREATE TABLE DefaultDemo
(
    ID INT,
    City VARCHAR(50) DEFAULT 'Pune'
);
