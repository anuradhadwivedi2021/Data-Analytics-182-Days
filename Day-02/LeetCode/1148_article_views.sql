-- Day 02 - LeetCode SQL
-- Problem 1148 - Article Views I
-- Difficulty: Easy
-- Topic: DISTINCT, ALIAS, ORDER BY
-- https://leetcode.com/problems/article-views-i/

SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id ASC;