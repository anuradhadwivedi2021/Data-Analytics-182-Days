-- Day 04 | CodeChef SQL
-- Problem: Div 2 Ranklist
-- Topic: WHERE, AND, AS and ORDER BY

-- Question:
-- Retrieve Division 2 participant usernames.
-- Rating must be at least 1600 and below 2000.
-- Sort participants by score in descending order.

-- Problem Link:
-- https://www.codechef.com/problems/DIV2RANKLIST

-- Solution:

SELECT username AS 'Div 2 Ranklist'
FROM Results
WHERE rating >= 1600
AND rating < 2000
ORDER BY score DESC;
