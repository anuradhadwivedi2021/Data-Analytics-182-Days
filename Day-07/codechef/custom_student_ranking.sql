-- Custom SQL Practice
-- Not an official CodeChef problem.
-- Rank students according to their marks.

SELECT Student_Name, Marks,
DENSE_RANK() OVER (
    ORDER BY Marks DESC
) AS Student_Rank
FROM Students;

-- Divide students into three performance groups.

SELECT Student_Name, Marks,
NTILE(3) OVER (
    ORDER BY Marks DESC, Student_ID
) AS Performance_Group
FROM Students;
