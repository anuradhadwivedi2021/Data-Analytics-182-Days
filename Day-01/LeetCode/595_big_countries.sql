-- Day 01 - LeetCode SQL
-- Problem 595 - Big Countries
-- Difficulty: Easy
-- Topic: SELECT, WHERE, OR
-- https://leetcode.com/problems/big-countries/

SELECT name, population, area
FROM World
WHERE area >= 3000000
OR population >= 25000000;