-- Day 03 - LeetCode SQL
-- Problem 620 - Not Boring Movies
-- Difficulty: Easy
-- Topic: Modulus, AND, ORDER BY
-- https://leetcode.com/problems/not-boring-movies/

SELECT *
FROM Cinema
WHERE id % 2 <> 0
AND description <> 'boring'
ORDER BY rating DESC;