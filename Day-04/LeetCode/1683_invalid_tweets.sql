-- Day 04 | LeetCode SQL
-- Problem 1683: Invalid Tweets
-- Difficulty: Easy
-- Database: MySQL
-- Topic: String Functions and Filtering

-- Question:
-- Find tweet IDs where the content contains
-- more than 15 characters.

-- Problem Link:
-- https://leetcode.com/problems/invalid-tweets/

-- Solution:

SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;
