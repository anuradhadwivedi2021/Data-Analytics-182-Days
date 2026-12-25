-- Temporary Table Practice

DROP TABLE IF EXISTS #Students;

CREATE TABLE #Students (
    Student_ID INT,
    Student_Name VARCHAR(50),
    Marks INT
);

INSERT INTO #Students VALUES
(1, 'Anuradha', 85),
(2, 'Rahul', 75),
(3, 'Priya', 92);

SELECT * FROM #Students;

SELECT AVG(CAST(Marks AS DECIMAL(10,2))) AS Average_Marks
FROM #Students;

SELECT * FROM #Students
WHERE Marks >= 80;

DROP TABLE #Students;
