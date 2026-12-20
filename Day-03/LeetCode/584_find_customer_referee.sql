-- Day 03 - LeetCode SQL
-- Problem 584 - Find Customer Referee
-- Difficulty: Easy
-- Topic: WHERE, NULL, OR
-- https://leetcode.com/problems/find-customer-referee/

SELECT name
FROM Customer
WHERE referee_id <> 2
OR referee_id IS NULL;