-- Day 03 - HackerRank SQL
-- Question: Higher Than 75 Marks
-- Difficulty: Easy
-- Topic: RIGHT and ORDER BY

SELECT NAME
FROM STUDENTS
WHERE MARKS > 75
ORDER BY RIGHT(NAME, 3), ID ASC;